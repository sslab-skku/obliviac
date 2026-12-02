(module
  (type $t0 (func (param i32 i32 i32) (result i32)))
  (type $t1 (func (param i32 i32) (result i32)))
  (type $t2 (func (param i32) (result i32)))
  (type $t3 (func (result i32)))
  (type $t4 (func (param i32)))
  (type $t5 (func (param i32 i32 i32 i32) (result i32)))
  (type $t6 (func (param i32 i32 i32 i32 i32) (result i32)))
  (type $t7 (func))
  (type $t8 (func (param i32 i32)))
  (type $t9 (func (param i32 i32 i32 i32)))
  (type $t10 (func (param i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t11 (func (param i32 i32 i32 i32 i32)))
  (type $t12 (func (param i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (func $f0 (type $t7)
    call $emscripten_stack_init)
  (func $eval_rsa_pub_priv (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32) (local $l24 i32) (local $l25 i32) (local $l26 i32) (local $l27 i32) (local $l28 i32) (local $l29 i32) (local $l30 i32) (local $l31 i32) (local $l32 i32) (local $l33 i32) (local $l34 i32) (local $l35 i32) (local $l36 i32) (local $l37 i32) (local $l38 i32) (local $l39 i32) (local $l40 i32) (local $l41 i32) (local $l42 i32) (local $l43 i32) (local $l44 i32) (local $l45 i32) (local $l46 i32) (local $l47 i32) (local $l48 i32) (local $l49 i32) (local $l50 i32) (local $l51 i32) (local $l52 i32) (local $l53 i32) (local $l54 i32) (local $l55 i32) (local $l56 i32) (local $l57 i32) (local $l58 i32) (local $l59 i32) (local $l60 i32) (local $l61 i32) (local $l62 i32) (local $l63 i32) (local $l64 i32) (local $l65 i32)
    global.get $g0
    local.set $l3
    i32.const 208
    local.set $l4
    local.get $l3
    local.get $l4
    i32.sub
    local.set $l5
    local.get $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=200
    local.get $l5
    local.get $p1
    i32.store offset=196
    local.get $l5
    local.get $p2
    i32.store offset=192
    i32.const 0
    local.set $l6
    local.get $l5
    local.get $l6
    i32.store offset=188
    i32.const 2048
    local.set $l7
    local.get $l5
    local.get $l7
    i32.store offset=184
    i32.const 0
    local.set $l8
    local.get $l5
    local.get $l8
    i32.store offset=180
    i32.const 8
    local.set $l9
    local.get $l5
    local.get $l9
    i32.add
    local.set $l10
    local.get $l10
    local.set $l11
    local.get $l11
    call $f46
    local.get $l5
    i32.load offset=184
    local.set $l12
    i32.const 8
    local.set $l13
    local.get $l5
    local.get $l13
    i32.add
    local.set $l14
    local.get $l14
    local.set $l15
    i32.const 1
    local.set $l16
    i32.const 0
    local.set $l17
    i32.const 65537
    local.set $l18
    local.get $l15
    local.get $l16
    local.get $l17
    local.get $l12
    local.get $l18
    call $f47
    drop
    i32.const 0
    local.set $l19
    local.get $l5
    local.get $l19
    i32.store offset=4
    block $B0
      block $B1
        loop $L2
          local.get $l5
          i32.load offset=4
          local.set $l20
          local.get $l5
          i32.load offset=200
          local.set $l21
          local.get $l20
          local.get $l21
          i32.lt_s
          local.set $l22
          i32.const 1
          local.set $l23
          local.get $l22
          local.get $l23
          i32.and
          local.set $l24
          local.get $l24
          i32.eqz
          br_if $B1
          local.get $l5
          i32.load offset=196
          local.set $l25
          i32.const 0
          local.set $l26
          local.get $l25
          local.get $l26
          i32.store8
          local.get $l5
          i32.load offset=196
          local.set $l27
          local.get $l5
          i32.load offset=196
          local.set $l28
          i32.const 8
          local.set $l29
          local.get $l5
          local.get $l29
          i32.add
          local.set $l30
          local.get $l30
          local.set $l31
          local.get $l31
          local.get $l27
          local.get $l28
          call $f51
          local.set $l32
          local.get $l5
          local.get $l32
          i32.store offset=180
          local.get $l5
          i32.load offset=180
          local.set $l33
          block $B3
            local.get $l33
            br_if $B3
            local.get $l5
            i32.load offset=180
            local.set $l34
            local.get $l5
            local.get $l34
            i32.store offset=204
            br $B0
          end
          local.get $l5
          i32.load offset=4
          local.set $l35
          i32.const 1
          local.set $l36
          local.get $l35
          local.get $l36
          i32.add
          local.set $l37
          local.get $l5
          local.get $l37
          i32.store offset=4
          br $L2
        end
        unreachable
      end
      i32.const 0
      local.set $l38
      local.get $l5
      local.get $l38
      i32.store
      block $B4
        loop $L5
          local.get $l5
          i32.load
          local.set $l39
          local.get $l5
          i32.load offset=200
          local.set $l40
          local.get $l39
          local.get $l40
          i32.lt_s
          local.set $l41
          i32.const 1
          local.set $l42
          local.get $l41
          local.get $l42
          i32.and
          local.set $l43
          local.get $l43
          i32.eqz
          br_if $B4
          local.get $l5
          i32.load offset=196
          local.set $l44
          i32.const 0
          local.set $l45
          local.get $l44
          local.get $l45
          i32.store8
          local.get $l5
          i32.load offset=196
          local.set $l46
          local.get $l5
          i32.load offset=196
          local.set $l47
          i32.const 8
          local.set $l48
          local.get $l5
          local.get $l48
          i32.add
          local.set $l49
          local.get $l49
          local.set $l50
          i32.const 1
          local.set $l51
          i32.const 0
          local.set $l52
          local.get $l50
          local.get $l51
          local.get $l52
          local.get $l46
          local.get $l47
          call $f52
          local.set $l53
          local.get $l5
          local.get $l53
          i32.store offset=180
          local.get $l5
          i32.load offset=180
          local.set $l54
          block $B6
            local.get $l54
            br_if $B6
            local.get $l5
            i32.load offset=180
            local.set $l55
            local.get $l5
            local.get $l55
            i32.store offset=204
            br $B0
          end
          local.get $l5
          i32.load
          local.set $l56
          i32.const 1
          local.set $l57
          local.get $l56
          local.get $l57
          i32.add
          local.set $l58
          local.get $l5
          local.get $l58
          i32.store
          br $L5
        end
        unreachable
      end
      i32.const 8
      local.set $l59
      local.get $l5
      local.get $l59
      i32.add
      local.set $l60
      local.get $l60
      local.set $l61
      local.get $l61
      call $f49
      i32.const 0
      local.set $l62
      local.get $l5
      local.get $l62
      i32.store offset=204
    end
    local.get $l5
    i32.load offset=204
    local.set $l63
    i32.const 208
    local.set $l64
    local.get $l5
    local.get $l64
    i32.add
    local.set $l65
    local.get $l65
    global.set $g0
    local.get $l63
    return)
  (func $f2 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32) (local $l24 i32) (local $l25 i32) (local $l26 i32) (local $l27 i32) (local $l28 i32) (local $l29 i32) (local $l30 i32) (local $l31 i32) (local $l32 i32) (local $l33 i32) (local $l34 i32) (local $l35 i32) (local $l36 i32) (local $l37 i32)
    global.get $g0
    local.set $l3
    i32.const 32
    local.set $l4
    local.get $l3
    local.get $l4
    i32.sub
    local.set $l5
    local.get $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=28
    local.get $l5
    local.get $p1
    i32.store offset=24
    local.get $l5
    local.get $p2
    i32.store offset=20
    local.get $l5
    i32.load offset=28
    local.set $l6
    i32.const 0
    local.set $l7
    local.get $l6
    local.get $l7
    i32.ne
    local.set $l8
    i32.const 1
    local.set $l9
    local.get $l8
    local.get $l9
    i32.and
    local.set $l10
    block $B0
      local.get $l10
      i32.eqz
      br_if $B0
      i32.const 0
      local.set $l11
      local.get $l5
      local.get $l11
      i32.store offset=28
    end
    block $B1
      loop $L2
        local.get $l5
        i32.load offset=20
        local.set $l12
        i32.const 0
        local.set $l13
        local.get $l12
        local.get $l13
        i32.gt_u
        local.set $l14
        i32.const 1
        local.set $l15
        local.get $l14
        local.get $l15
        i32.and
        local.set $l16
        local.get $l16
        i32.eqz
        br_if $B1
        local.get $l5
        i32.load offset=20
        local.set $l17
        local.get $l5
        local.get $l17
        i32.store offset=16
        local.get $l5
        i32.load offset=16
        local.set $l18
        i32.const 4
        local.set $l19
        local.get $l18
        local.get $l19
        i32.gt_u
        local.set $l20
        i32.const 1
        local.set $l21
        local.get $l20
        local.get $l21
        i32.and
        local.set $l22
        block $B3
          local.get $l22
          i32.eqz
          br_if $B3
          i32.const 4
          local.set $l23
          local.get $l5
          local.get $l23
          i32.store offset=16
        end
        call $f3
        local.set $l24
        local.get $l5
        local.get $l24
        i32.store offset=12
        local.get $l5
        i32.load offset=24
        local.set $l25
        local.get $l5
        i32.load offset=16
        local.set $l26
        i32.const 12
        local.set $l27
        local.get $l5
        local.get $l27
        i32.add
        local.set $l28
        local.get $l25
        local.get $l28
        local.get $l26
        call $f57
        drop
        local.get $l5
        i32.load offset=16
        local.set $l29
        local.get $l5
        i32.load offset=24
        local.set $l30
        local.get $l30
        local.get $l29
        i32.add
        local.set $l31
        local.get $l5
        local.get $l31
        i32.store offset=24
        local.get $l5
        i32.load offset=16
        local.set $l32
        local.get $l5
        i32.load offset=20
        local.set $l33
        local.get $l33
        local.get $l32
        i32.sub
        local.set $l34
        local.get $l5
        local.get $l34
        i32.store offset=20
        br $L2
      end
      unreachable
    end
    i32.const 0
    local.set $l35
    i32.const 32
    local.set $l36
    local.get $l5
    local.get $l36
    i32.add
    local.set $l37
    local.get $l37
    global.set $g0
    local.get $l35
    return)
  (func $f3 (type $t3) (result i32)
    (local $l0 i32) (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32)
    i32.const 0
    local.set $l0
    local.get $l0
    i32.load offset=68452
    local.set $l1
    i32.const 214013
    local.set $l2
    local.get $l1
    local.get $l2
    i32.mul
    local.set $l3
    i32.const 2531011
    local.set $l4
    local.get $l3
    local.get $l4
    i32.add
    local.set $l5
    i32.const 0
    local.set $l6
    local.get $l6
    local.get $l5
    i32.store offset=68452
    i32.const 0
    local.set $l7
    local.get $l7
    i32.load offset=68452
    local.set $l8
    i32.const 16
    local.set $l9
    local.get $l8
    local.get $l9
    i32.shr_u
    local.set $l10
    i32.const 32767
    local.set $l11
    local.get $l10
    local.get $l11
    i32.and
    local.set $l12
    local.get $l12
    return)
  (func $f4 (type $t8) (param $p0 i32) (param $p1 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 0
      local.get $p1
      i32.const 0
      i32.load offset=65536
      call_indirect $__indirect_function_table (type $t0)
      drop
    end)
  (func $f5 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    local.get $p0
    local.get $p1
    i32.eq)
  (func $f6 (type $t9) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    block $B0
      local.get $p0
      i32.eqz
      br_if $B0
      i32.const 0
      local.set $l4
      i32.const 0
      local.get $p3
      i32.sub
      local.set $l5
      local.get $p0
      i32.const 1
      i32.and
      local.set $l6
      local.get $p3
      i32.const -1
      i32.add
      local.set $p3
      block $B1
        local.get $p0
        i32.const 1
        i32.eq
        br_if $B1
        local.get $p0
        i32.const -2
        i32.and
        local.set $l7
        i32.const 0
        local.set $l4
        i32.const 0
        local.set $l8
        loop $L2
          local.get $p1
          local.get $l4
          i32.const 2
          i32.shl
          local.tee $p0
          i32.add
          local.tee $l9
          local.get $l9
          i32.load
          local.get $p3
          i32.and
          local.get $p2
          local.get $p0
          i32.add
          i32.load
          local.get $l5
          i32.and
          i32.or
          i32.store
          local.get $p1
          local.get $p0
          i32.const 4
          i32.or
          local.tee $p0
          i32.add
          local.tee $l9
          local.get $l9
          i32.load
          local.get $p3
          i32.and
          local.get $p2
          local.get $p0
          i32.add
          i32.load
          local.get $l5
          i32.and
          i32.or
          i32.store
          local.get $l4
          i32.const 2
          i32.add
          local.set $l4
          local.get $l8
          i32.const 2
          i32.add
          local.tee $l8
          local.get $l7
          i32.ne
          br_if $L2
        end
      end
      local.get $l6
      i32.eqz
      br_if $B0
      local.get $p1
      local.get $l4
      i32.const 2
      i32.shl
      local.tee $l4
      i32.add
      local.tee $p0
      local.get $p0
      i32.load
      local.get $p3
      i32.and
      local.get $p2
      local.get $l4
      i32.add
      i32.load
      local.get $l5
      i32.and
      i32.or
      i32.store
    end)
  (func $f7 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32)
    block $B0
      local.get $p0
      local.get $p1
      i32.load offset=4
      call $f10
      local.tee $l3
      br_if $B0
      local.get $p0
      local.get $p1
      i32.load
      i32.const 1
      i32.add
      local.get $p2
      i32.const 1
      i32.shl
      local.tee $l4
      i32.and
      local.get $p0
      i32.load
      i32.const 1
      i32.add
      local.get $l4
      i32.const -1
      i32.xor
      i32.and
      i32.or
      i32.const -1
      i32.add
      i32.store
      local.get $p0
      i32.load offset=8
      local.set $l5
      block $B1
        local.get $p1
        i32.load offset=4
        local.tee $l6
        i32.eqz
        br_if $B1
        i32.const 0
        local.set $l4
        i32.const 0
        local.get $p2
        i32.sub
        local.set $l7
        local.get $p1
        i32.load offset=8
        local.set $l8
        local.get $l6
        i32.const 1
        i32.and
        local.set $l9
        local.get $p2
        i32.const -1
        i32.add
        local.set $l10
        block $B2
          local.get $l6
          i32.const 1
          i32.eq
          br_if $B2
          local.get $l6
          i32.const -2
          i32.and
          local.set $l11
          i32.const 0
          local.set $l4
          i32.const 0
          local.set $l12
          loop $L3
            local.get $l5
            local.get $l4
            i32.const 2
            i32.shl
            local.tee $p1
            i32.add
            local.tee $l13
            local.get $l13
            i32.load
            local.get $l10
            i32.and
            local.get $l8
            local.get $p1
            i32.add
            i32.load
            local.get $l7
            i32.and
            i32.or
            i32.store
            local.get $l5
            local.get $p1
            i32.const 4
            i32.or
            local.tee $p1
            i32.add
            local.tee $l13
            local.get $l13
            i32.load
            local.get $l10
            i32.and
            local.get $l8
            local.get $p1
            i32.add
            i32.load
            local.get $l7
            i32.and
            i32.or
            i32.store
            local.get $l4
            i32.const 2
            i32.add
            local.set $l4
            local.get $l12
            i32.const 2
            i32.add
            local.tee $l12
            local.get $l11
            i32.ne
            br_if $L3
          end
        end
        local.get $l9
        i32.eqz
        br_if $B1
        local.get $l5
        local.get $l4
        i32.const 2
        i32.shl
        local.tee $l4
        i32.add
        local.tee $p1
        local.get $p1
        i32.load
        local.get $l10
        i32.and
        local.get $l8
        local.get $l4
        i32.add
        i32.load
        local.get $l7
        i32.and
        i32.or
        i32.store
      end
      local.get $l6
      local.get $p0
      i32.load offset=4
      local.tee $l10
      i32.ge_u
      br_if $B0
      local.get $l6
      local.set $l4
      block $B4
        local.get $l10
        local.get $l6
        i32.sub
        i32.const 3
        i32.and
        local.tee $l8
        i32.eqz
        br_if $B4
        i32.const 0
        local.set $p1
        local.get $l6
        local.set $l4
        loop $L5
          local.get $l5
          local.get $l4
          i32.const 2
          i32.shl
          i32.add
          local.tee $l7
          i32.const 0
          local.get $l7
          i32.load
          local.get $p2
          select
          i32.store
          local.get $l4
          i32.const 1
          i32.add
          local.set $l4
          local.get $p1
          i32.const 1
          i32.add
          local.tee $p1
          local.get $l8
          i32.ne
          br_if $L5
        end
      end
      local.get $l6
      local.get $l10
      i32.sub
      i32.const -4
      i32.gt_u
      br_if $B0
      local.get $l5
      i32.const 12
      i32.add
      local.set $l8
      local.get $l5
      i32.const 8
      i32.add
      local.set $l12
      local.get $l5
      i32.const 4
      i32.add
      local.set $l13
      loop $L6
        local.get $l5
        local.get $l4
        i32.const 2
        i32.shl
        local.tee $p1
        i32.add
        local.tee $l7
        i32.const 0
        local.get $l7
        i32.load
        local.get $p2
        select
        i32.store
        local.get $l13
        local.get $p1
        i32.add
        local.tee $l7
        i32.const 0
        local.get $l7
        i32.load
        local.get $p2
        select
        i32.store
        local.get $l12
        local.get $p1
        i32.add
        local.tee $l7
        i32.const 0
        local.get $l7
        i32.load
        local.get $p2
        select
        i32.store
        local.get $l8
        local.get $p1
        i32.add
        local.tee $p1
        i32.const 0
        local.get $p1
        i32.load
        local.get $p2
        select
        i32.store
        local.get $l4
        i32.const 4
        i32.add
        local.tee $l4
        local.get $l10
        i32.ne
        br_if $L6
      end
    end
    local.get $l3)
  (func $f8 (type $t4) (param $p0 i32)
    local.get $p0
    i32.const 0
    i32.store offset=8
    local.get $p0
    i64.const 1
    i64.store align=4)
  (func $f9 (type $t4) (param $p0 i32)
    (local $l1 i32)
    block $B0
      local.get $p0
      i32.eqz
      br_if $B0
      block $B1
        local.get $p0
        i32.load offset=8
        local.tee $l1
        i32.eqz
        br_if $B1
        local.get $l1
        local.get $p0
        i32.load offset=4
        i32.const 2
        i32.shl
        call $f4
        local.get $p0
        i32.load offset=8
        call $f64
      end
      local.get $p0
      i32.const 0
      i32.store offset=8
      local.get $p0
      i64.const 1
      i64.store align=4
    end)
  (func $f10 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32)
    i32.const -16
    local.set $l2
    block $B0
      local.get $p1
      i32.const 10000
      i32.gt_u
      br_if $B0
      block $B1
        local.get $p0
        i32.load offset=4
        local.tee $l3
        local.get $p1
        i32.ge_u
        br_if $B1
        local.get $p1
        i32.const 4
        call $f65
        local.tee $l4
        i32.eqz
        br_if $B0
        block $B2
          local.get $p0
          i32.load offset=8
          local.tee $l2
          i32.eqz
          br_if $B2
          local.get $l4
          local.get $l2
          local.get $l3
          i32.const 2
          i32.shl
          local.tee $l3
          call $f57
          drop
          local.get $l2
          local.get $l3
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l4
        i32.store offset=8
        local.get $p0
        local.get $p1
        i32.store offset=4
      end
      i32.const 0
      local.set $l2
    end
    local.get $l2)
  (func $f11 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32)
    block $B0
      local.get $p0
      local.get $p1
      i32.eq
      br_if $B0
      block $B1
        block $B2
          block $B3
            block $B4
              block $B5
                local.get $p1
                i32.load offset=4
                local.tee $l2
                i32.eqz
                br_if $B5
                loop $L6
                  local.get $l2
                  local.tee $l3
                  i32.const -1
                  i32.add
                  local.tee $l2
                  i32.eqz
                  br_if $B4
                  local.get $p1
                  i32.load offset=8
                  local.get $l2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $L6
                end
                local.get $p0
                local.get $p1
                i32.load
                i32.store
                local.get $p0
                i32.load offset=4
                local.tee $l4
                local.get $l3
                i32.ge_u
                br_if $B2
                local.get $l3
                i32.const 10000
                i32.le_u
                br_if $B3
                i32.const -16
                return
              end
              local.get $p0
              i32.load offset=4
              local.tee $l2
              i32.eqz
              br_if $B0
              local.get $p0
              i32.const 1
              i32.store
              local.get $p0
              i32.load offset=8
              i32.const 0
              local.get $l2
              i32.const 2
              i32.shl
              call $f58
              drop
              i32.const 0
              return
            end
            local.get $p0
            local.get $p1
            i32.load
            i32.store
            local.get $p0
            i32.load offset=4
            local.tee $l4
            br_if $B2
            i32.const 0
            local.set $l4
          end
          block $B7
            local.get $l3
            i32.const 4
            call $f65
            local.tee $l2
            br_if $B7
            i32.const -16
            return
          end
          block $B8
            local.get $p0
            i32.load offset=8
            local.tee $l5
            i32.eqz
            br_if $B8
            local.get $l2
            local.get $l5
            local.get $l4
            i32.const 2
            i32.shl
            local.tee $l4
            call $f57
            drop
            local.get $l5
            local.get $l4
            call $f4
            local.get $p0
            i32.load offset=8
            call $f64
          end
          local.get $p0
          local.get $l2
          i32.store offset=8
          local.get $p0
          local.get $l3
          i32.store offset=4
          br $B1
        end
        local.get $p0
        i32.load offset=8
        local.get $l3
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        local.get $l4
        local.get $l3
        i32.sub
        i32.const 2
        i32.shl
        call $f58
        drop
        local.get $p0
        i32.load offset=8
        local.set $l2
      end
      local.get $l2
      local.get $p1
      i32.load offset=8
      local.get $l3
      i32.const 2
      i32.shl
      call $f57
      drop
    end
    i32.const 0)
  (func $f12 (type $t8) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    i32.const 8
    i32.add
    local.tee $l3
    local.get $p0
    i32.const 8
    i32.add
    local.tee $l4
    i32.load
    i32.store
    local.get $l2
    local.get $p0
    i64.load align=4
    i64.store
    local.get $l4
    local.get $p1
    i32.const 8
    i32.add
    local.tee $l5
    i32.load
    i32.store
    local.get $p0
    local.get $p1
    i64.load align=4
    i64.store align=4
    local.get $l5
    local.get $l3
    i32.load
    i32.store
    local.get $p1
    local.get $l2
    i64.load
    i64.store align=4)
  (func $f13 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    block $B0
      block $B1
        local.get $p0
        i32.load offset=4
        local.tee $l2
        i32.eqz
        br_if $B1
        local.get $l2
        i32.const 2
        i32.shl
        local.set $l3
        local.get $p0
        i32.load offset=8
        local.set $l2
        br $B0
      end
      block $B2
        i32.const 1
        i32.const 4
        call $f65
        local.tee $l2
        br_if $B2
        i32.const -16
        return
      end
      block $B3
        local.get $p0
        i32.load offset=8
        local.tee $l3
        i32.eqz
        br_if $B3
        local.get $l3
        i32.const 0
        call $f4
        local.get $p0
        i32.load offset=8
        call $f64
      end
      local.get $p0
      local.get $l2
      i32.store offset=8
      local.get $p0
      i32.const 1
      i32.store offset=4
      i32.const 4
      local.set $l3
    end
    local.get $l2
    i32.const 0
    local.get $l3
    call $f58
    drop
    local.get $p0
    i32.load offset=8
    local.get $p1
    local.get $p1
    i32.const 31
    i32.shr_s
    local.tee $l2
    i32.xor
    local.get $l2
    i32.sub
    i32.store
    local.get $p0
    i32.const 1
    i32.const -1
    local.get $p1
    i32.const -1
    i32.gt_s
    select
    i32.store
    i32.const 0)
  (func $f14 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32)
    i32.const 0
    local.set $l2
    block $B0
      local.get $p0
      i32.load offset=4
      i32.const 5
      i32.shl
      local.get $p1
      i32.le_u
      br_if $B0
      local.get $p0
      i32.load offset=8
      local.get $p1
      i32.const 3
      i32.shr_u
      i32.const 536870908
      i32.and
      i32.add
      i32.load
      local.get $p1
      i32.shr_u
      i32.const 1
      i32.and
      local.set $l2
    end
    local.get $l2)
  (func $f15 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32)
    block $B0
      local.get $p0
      i32.load offset=4
      local.tee $l1
      br_if $B0
      i32.const 0
      return
    end
    local.get $p0
    i32.load offset=8
    local.set $p0
    block $B1
      loop $L2
        block $B3
          local.get $l1
          i32.const -1
          i32.add
          local.tee $l1
          br_if $B3
          local.get $p0
          i32.load
          local.set $l2
          i32.const 32
          local.set $l3
          br $B1
        end
        local.get $p0
        local.get $l1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee $l2
        i32.eqz
        br_if $L2
      end
      local.get $l1
      i32.const 5
      i32.shl
      i32.const 32
      i32.add
      local.set $l3
    end
    i32.const 0
    local.set $l1
    block $B4
      local.get $l2
      i32.const 0
      i32.lt_s
      br_if $B4
      i32.const -2147483648
      local.set $l4
      block $B5
        loop $L6
          local.get $l1
          local.tee $p0
          i32.const 30
          i32.gt_u
          br_if $B5
          local.get $p0
          i32.const 1
          i32.add
          local.set $l1
          local.get $l4
          i32.const 1
          i32.shr_u
          local.tee $l4
          local.get $l2
          i32.and
          i32.eqz
          br_if $L6
        end
      end
      local.get $p0
      i32.const -1
      i32.xor
      local.set $l1
    end
    local.get $l3
    local.get $l1
    i32.add)
  (func $f16 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32)
    block $B0
      local.get $p0
      i32.load offset=4
      local.tee $l1
      br_if $B0
      i32.const 0
      return
    end
    local.get $p0
    i32.load offset=8
    local.set $p0
    block $B1
      loop $L2
        block $B3
          local.get $l1
          i32.const -1
          i32.add
          local.tee $l1
          br_if $B3
          local.get $p0
          i32.load
          local.set $l2
          i32.const 39
          local.set $l3
          br $B1
        end
        local.get $p0
        local.get $l1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee $l2
        i32.eqz
        br_if $L2
      end
      local.get $l1
      i32.const 5
      i32.shl
      i32.const 39
      i32.add
      local.set $l3
    end
    i32.const 0
    local.set $l1
    block $B4
      local.get $l2
      i32.const 0
      i32.lt_s
      br_if $B4
      i32.const -2147483648
      local.set $l4
      block $B5
        loop $L6
          local.get $l1
          local.tee $p0
          i32.const 30
          i32.gt_u
          br_if $B5
          local.get $p0
          i32.const 1
          i32.add
          local.set $l1
          local.get $l4
          i32.const 1
          i32.shr_u
          local.tee $l4
          local.get $l2
          i32.and
          i32.eqz
          br_if $L6
        end
      end
      local.get $p0
      i32.const -1
      i32.xor
      local.set $l1
    end
    local.get $l3
    local.get $l1
    i32.add
    i32.const 3
    i32.shr_u)
  (func $f17 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32)
    block $B0
      block $B1
        local.get $p1
        i32.load offset=4
        local.tee $l3
        i32.eqz
        br_if $B1
        local.get $p1
        i32.load offset=8
        i32.const -4
        i32.add
        local.set $l4
        block $B2
          loop $L3
            local.get $l4
            local.get $l3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br_if $B2
            local.get $l3
            i32.const -1
            i32.add
            local.tee $l3
            br_if $L3
            br $B1
          end
          unreachable
        end
        local.get $p2
        br_if $B0
      end
      block $B4
        block $B5
          local.get $p0
          i32.load offset=4
          local.tee $l3
          i32.eqz
          br_if $B5
          local.get $l3
          i32.const 2
          i32.shl
          local.set $l4
          local.get $p0
          i32.load offset=8
          local.set $l3
          br $B4
        end
        block $B6
          i32.const 1
          i32.const 4
          call $f65
          local.tee $l3
          br_if $B6
          i32.const -16
          return
        end
        block $B7
          local.get $p0
          i32.load offset=8
          local.tee $l4
          i32.eqz
          br_if $B7
          local.get $l4
          i32.const 0
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l3
        i32.store offset=8
        local.get $p0
        i32.const 1
        i32.store offset=4
        i32.const 4
        local.set $l4
      end
      local.get $l3
      i32.const 0
      local.get $l4
      call $f58
      drop
      local.get $p0
      i32.load offset=8
      i32.const 0
      i32.store
      local.get $p0
      i32.const 1
      i32.store
      i32.const 0
      return
    end
    i32.const -16
    local.set $l4
    block $B8
      local.get $l3
      i32.const 1
      i32.add
      local.tee $l5
      i32.const 10000
      i32.gt_u
      br_if $B8
      block $B9
        local.get $p0
        i32.load offset=4
        local.tee $l6
        local.get $l5
        i32.ge_u
        br_if $B9
        local.get $l5
        i32.const 4
        call $f65
        local.tee $l7
        i32.eqz
        br_if $B8
        block $B10
          local.get $p0
          i32.load offset=8
          local.tee $l4
          i32.eqz
          br_if $B10
          local.get $l7
          local.get $l4
          local.get $l6
          i32.const 2
          i32.shl
          local.tee $l6
          call $f57
          drop
          local.get $l4
          local.get $l6
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l7
        i32.store offset=8
        local.get $p0
        local.get $l5
        i32.store offset=4
      end
      local.get $p0
      local.get $p1
      call $f11
      local.tee $l4
      br_if $B8
      local.get $l3
      local.get $p1
      i32.load offset=8
      local.get $p0
      i32.load offset=8
      local.get $p2
      i32.const -1
      i32.add
      call $f19
      i32.const 0
      local.set $l4
    end
    local.get $l4)
  (func $f18 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32)
    block $B0
      block $B1
        block $B2
          block $B3
            local.get $p2
            i32.load
            local.get $p1
            i32.load
            local.tee $l3
            i32.mul
            i32.const -1
            i32.gt_s
            br_if $B3
            i32.const 0
            local.set $l4
            i32.const 0
            local.set $l5
            block $B4
              local.get $p1
              i32.load offset=4
              local.tee $l6
              i32.eqz
              br_if $B4
              local.get $p1
              i32.load offset=8
              i32.const -4
              i32.add
              local.set $l5
              loop $L5
                block $B6
                  local.get $l5
                  local.get $l6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B6
                  local.get $l6
                  local.set $l5
                  br $B4
                end
                local.get $l6
                i32.const -1
                i32.add
                local.tee $l6
                br_if $L5
              end
              i32.const 0
              local.set $l5
            end
            block $B7
              local.get $p2
              i32.load offset=4
              local.tee $l6
              i32.eqz
              br_if $B7
              local.get $p2
              i32.load offset=8
              i32.const -4
              i32.add
              local.set $l7
              loop $L8
                block $B9
                  local.get $l7
                  local.get $l6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B9
                  local.get $l6
                  local.set $l4
                  br $B7
                end
                local.get $l6
                i32.const -1
                i32.add
                local.tee $l6
                br_if $L8
              end
            end
            local.get $l5
            local.get $l4
            i32.gt_u
            br_if $B2
            local.get $l4
            local.get $l5
            i32.or
            i32.eqz
            br_if $B2
            block $B10
              local.get $l4
              local.get $l5
              i32.gt_u
              br_if $B10
              loop $L11
                local.get $l5
                i32.eqz
                br_if $B2
                local.get $p1
                i32.load offset=8
                local.get $l5
                i32.const -1
                i32.add
                local.tee $l5
                i32.const 2
                i32.shl
                local.tee $l6
                i32.add
                i32.load
                local.tee $l7
                local.get $p2
                i32.load offset=8
                local.get $l6
                i32.add
                i32.load
                local.tee $l6
                i32.gt_u
                br_if $B2
                local.get $l7
                local.get $l6
                i32.ge_u
                br_if $L11
              end
            end
            local.get $p0
            local.get $p2
            local.get $p1
            call $f30
            local.tee $l6
            br_if $B0
            i32.const 0
            local.get $l3
            i32.sub
            local.set $l3
            br $B1
          end
          local.get $p0
          local.get $p1
          local.get $p2
          call $f29
          local.tee $l6
          br_if $B0
          br $B1
        end
        local.get $p0
        local.get $p1
        local.get $p2
        call $f30
        local.tee $l6
        br_if $B0
      end
      local.get $p0
      local.get $l3
      i32.store
      i32.const 0
      local.set $l6
    end
    local.get $l6)
  (func $f19 (type $t9) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i64) (local $l8 i64)
    i32.const 0
    local.set $l4
    block $B0
      local.get $p0
      i32.const 16
      i32.lt_u
      br_if $B0
      local.get $p3
      i64.extend_i32_u
      local.set $l7
      i32.const 0
      local.set $l4
      loop $L1
        local.get $p2
        local.get $l4
        local.get $p1
        i64.load32_u
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l5
        local.get $p2
        i32.load
        i32.add
        local.tee $l6
        i32.store
        local.get $p2
        local.get $l5
        local.get $l4
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l5
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=4
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=4
        i32.add
        local.tee $l6
        i32.store offset=4
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=8
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=8
        i32.add
        local.tee $l6
        i32.store offset=8
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=12
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=12
        i32.add
        local.tee $l6
        i32.store offset=12
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=16
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=16
        i32.add
        local.tee $l6
        i32.store offset=16
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=20
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=20
        i32.add
        local.tee $l6
        i32.store offset=20
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=24
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=24
        i32.add
        local.tee $l6
        i32.store offset=24
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=28
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=28
        i32.add
        local.tee $l6
        i32.store offset=28
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=32
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=32
        i32.add
        local.tee $l6
        i32.store offset=32
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=36
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=36
        i32.add
        local.tee $l6
        i32.store offset=36
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=40
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=40
        i32.add
        local.tee $l6
        i32.store offset=40
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=44
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=44
        i32.add
        local.tee $l6
        i32.store offset=44
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=48
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=48
        i32.add
        local.tee $l6
        i32.store offset=48
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=52
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=52
        i32.add
        local.tee $l6
        i32.store offset=52
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=56
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=56
        i32.add
        local.tee $l6
        i32.store offset=56
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=60
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=60
        i32.add
        local.tee $l6
        i32.store offset=60
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.set $l4
        local.get $p2
        i32.const 64
        i32.add
        local.set $p2
        local.get $p1
        i32.const 64
        i32.add
        local.set $p1
        local.get $p0
        i32.const -16
        i32.add
        local.tee $p0
        i32.const 15
        i32.gt_u
        br_if $L1
      end
    end
    block $B2
      local.get $p0
      i32.const 8
      i32.lt_u
      br_if $B2
      local.get $p3
      i64.extend_i32_u
      local.set $l7
      loop $L3
        local.get $p2
        local.get $l4
        local.get $p1
        i64.load32_u
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l5
        local.get $p2
        i32.load
        i32.add
        local.tee $l6
        i32.store
        local.get $p2
        local.get $l5
        local.get $l4
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l5
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=4
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=4
        i32.add
        local.tee $l6
        i32.store offset=4
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=8
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=8
        i32.add
        local.tee $l6
        i32.store offset=8
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=12
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=12
        i32.add
        local.tee $l6
        i32.store offset=12
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=16
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=16
        i32.add
        local.tee $l6
        i32.store offset=16
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=20
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=20
        i32.add
        local.tee $l6
        i32.store offset=20
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=24
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=24
        i32.add
        local.tee $l6
        i32.store offset=24
        local.get $p2
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.tee $l5
        local.get $p1
        i64.load32_u offset=28
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=28
        i32.add
        local.tee $l6
        i32.store offset=28
        local.get $l4
        local.get $l5
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.set $l4
        local.get $p2
        i32.const 32
        i32.add
        local.set $p2
        local.get $p1
        i32.const 32
        i32.add
        local.set $p1
        local.get $p0
        i32.const -8
        i32.add
        local.tee $p0
        i32.const 7
        i32.gt_u
        br_if $L3
      end
    end
    block $B4
      local.get $p0
      i32.eqz
      br_if $B4
      local.get $p3
      i64.extend_i32_u
      local.set $l7
      block $B5
        block $B6
          local.get $p0
          i32.const 1
          i32.and
          br_if $B6
          local.get $p0
          local.set $l5
          br $B5
        end
        local.get $p2
        local.get $l4
        local.get $p1
        i64.load32_u
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l5
        local.get $p2
        i32.load
        i32.add
        local.tee $l6
        i32.store
        local.get $l5
        local.get $l4
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l5
        i32.lt_u
        i32.add
        local.set $l4
        local.get $p0
        i32.const -1
        i32.add
        local.set $l5
        local.get $p2
        i32.const 4
        i32.add
        local.set $p2
        local.get $p1
        i32.const 4
        i32.add
        local.set $p1
      end
      local.get $p0
      i32.const 1
      i32.eq
      br_if $B4
      loop $L7
        local.get $p2
        local.get $l4
        local.get $p1
        i64.load32_u
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $p0
        local.get $p2
        i32.load
        i32.add
        local.tee $l6
        i32.store
        local.get $p2
        local.get $p0
        local.get $l4
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $p0
        i32.lt_u
        i32.add
        local.tee $p0
        local.get $p1
        i64.load32_u offset=4
        local.get $l7
        i64.mul
        local.tee $l8
        i32.wrap_i64
        i32.add
        local.tee $l4
        local.get $p2
        i32.load offset=4
        i32.add
        local.tee $l6
        i32.store offset=4
        local.get $l4
        local.get $p0
        i32.lt_u
        local.get $l8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.add
        local.get $l6
        local.get $l4
        i32.lt_u
        i32.add
        local.set $l4
        local.get $p2
        i32.const 8
        i32.add
        local.set $p2
        local.get $p1
        i32.const 8
        i32.add
        local.set $p1
        local.get $l5
        i32.const -2
        i32.add
        local.tee $l5
        br_if $L7
      end
    end
    block $B8
      local.get $l4
      i32.eqz
      br_if $B8
      local.get $p2
      local.get $p2
      i32.load
      local.tee $p1
      local.get $l4
      i32.add
      local.tee $l4
      i32.store
      local.get $l4
      local.get $p1
      i32.ge_u
      br_if $B8
      loop $L9
        local.get $p2
        local.get $p2
        i32.load offset=4
        i32.const 1
        i32.add
        local.tee $p1
        i32.store offset=4
        local.get $p2
        i32.const 4
        i32.add
        local.set $p2
        local.get $p1
        i32.eqz
        br_if $L9
      end
    end)
  (func $f20 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    i32.const 1
    i32.store offset=8
    local.get $l3
    i32.const 1
    i32.const -1
    local.get $p2
    i32.const -1
    i32.gt_s
    select
    i32.store offset=4
    local.get $l3
    local.get $p2
    local.get $p2
    i32.const 31
    i32.shr_s
    local.tee $l4
    i32.xor
    local.get $l4
    i32.sub
    i32.store
    local.get $l3
    local.get $l3
    i32.store offset=12
    local.get $p0
    local.get $p1
    local.get $l3
    i32.const 4
    i32.add
    call $f18
    local.set $p2
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0
    local.get $p2)
  (func $f21 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i64)
    global.get $g0
    i32.const 80
    i32.sub
    local.tee $l4
    global.set $g0
    i32.const -12
    local.set $l5
    block $B0
      local.get $p3
      i32.load offset=4
      local.tee $l6
      i32.eqz
      br_if $B0
      local.get $p3
      i32.load offset=8
      local.tee $l7
      i32.const -4
      i32.add
      local.set $l8
      local.get $l6
      local.set $l9
      block $B1
        loop $L2
          local.get $l8
          local.get $l9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br_if $B1
          local.get $l9
          i32.const -1
          i32.add
          local.tee $l9
          br_if $L2
          br $B0
        end
        unreachable
      end
      local.get $p3
      i32.load
      i32.eqz
      br_if $B0
      i32.const 0
      local.set $l5
      local.get $l4
      i32.const 0
      i32.store offset=76
      local.get $l4
      i64.const 1
      i64.store offset=68 align=4
      local.get $l4
      i32.const 0
      i32.store offset=64
      local.get $l4
      i64.const 1
      i64.store offset=56 align=4
      local.get $l4
      i32.const 0
      i32.store offset=52
      local.get $l4
      i64.const 1
      i64.store offset=44 align=4
      local.get $l4
      i32.const 0
      i32.store offset=40
      local.get $l4
      i64.const 1
      i64.store offset=32 align=4
      local.get $l4
      i64.const 12884901889
      i64.store offset=20 align=4
      local.get $l4
      local.get $l4
      i32.const 8
      i32.add
      i32.store offset=28
      block $B3
        local.get $p2
        i32.load offset=4
        local.tee $l9
        i32.eqz
        br_if $B3
        local.get $p2
        i32.load offset=8
        i32.const -4
        i32.add
        local.set $l10
        loop $L4
          block $B5
            local.get $l10
            local.get $l9
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if $B5
            local.get $l9
            local.set $l5
            br $B3
          end
          local.get $l9
          i32.const -1
          i32.add
          local.tee $l9
          br_if $L4
        end
      end
      block $B6
        loop $L7
          local.get $l8
          local.get $l6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br_if $B6
          local.get $l6
          i32.const -1
          i32.add
          local.tee $l6
          br_if $L7
        end
        i32.const 0
        local.set $l6
      end
      block $B8
        block $B9
          local.get $l5
          local.get $l6
          i32.gt_u
          br_if $B9
          local.get $l6
          local.get $l5
          i32.or
          i32.eqz
          br_if $B9
          block $B10
            local.get $l6
            local.get $l5
            i32.gt_u
            br_if $B10
            loop $L11
              local.get $l5
              i32.eqz
              br_if $B9
              local.get $p2
              i32.load offset=8
              local.get $l5
              i32.const -1
              i32.add
              local.tee $l5
              i32.const 2
              i32.shl
              local.tee $l9
              i32.add
              i32.load
              local.tee $l8
              local.get $l7
              local.get $l9
              i32.add
              i32.load
              local.tee $l9
              i32.gt_u
              br_if $B9
              local.get $l8
              local.get $l9
              i32.ge_u
              br_if $L11
            end
          end
          block $B12
            local.get $p0
            i32.eqz
            br_if $B12
            block $B13
              block $B14
                local.get $p0
                i32.load offset=4
                local.tee $l9
                i32.eqz
                br_if $B14
                local.get $l9
                i32.const 2
                i32.shl
                local.set $l8
                local.get $p0
                i32.load offset=8
                local.set $l9
                br $B13
              end
              block $B15
                i32.const 1
                i32.const 4
                call $f65
                local.tee $l9
                br_if $B15
                i32.const -16
                local.set $l9
                br $B8
              end
              block $B16
                local.get $p0
                i32.load offset=8
                local.tee $l8
                i32.eqz
                br_if $B16
                local.get $l8
                i32.const 0
                call $f4
                local.get $p0
                i32.load offset=8
                call $f64
              end
              local.get $p0
              local.get $l9
              i32.store offset=8
              local.get $p0
              i32.const 1
              i32.store offset=4
              i32.const 4
              local.set $l8
            end
            local.get $l9
            i32.const 0
            local.get $l8
            call $f58
            drop
            local.get $p0
            i32.load offset=8
            i32.const 0
            i32.store
            local.get $p0
            i32.const 1
            i32.store
          end
          i32.const 0
          local.set $l5
          local.get $p1
          i32.eqz
          br_if $B0
          local.get $p1
          local.get $p2
          call $f11
          local.tee $l9
          br_if $B8
          br $B0
        end
        local.get $l4
        i32.const 68
        i32.add
        local.get $p2
        call $f11
        local.tee $l9
        br_if $B8
        local.get $l4
        i32.const 56
        i32.add
        local.get $p3
        call $f11
        local.tee $l9
        br_if $B8
        local.get $l4
        i32.const 1
        i32.store offset=68
        local.get $l4
        i32.const 1
        i32.store offset=56
        i32.const -16
        local.set $l9
        local.get $p2
        i32.load offset=4
        i32.const 2
        i32.add
        local.tee $l8
        i32.const 10000
        i32.gt_u
        br_if $B8
        block $B17
          block $B18
            local.get $l8
            i32.eqz
            br_if $B18
            local.get $l8
            i32.const 4
            call $f65
            local.tee $l6
            i32.eqz
            br_if $B8
            local.get $l4
            local.get $l6
            i32.store offset=52
            local.get $l4
            local.get $l8
            i32.store offset=48
            local.get $l8
            i32.const 2
            i32.shl
            local.set $l8
            br $B17
          end
          i32.const 4
          local.set $l8
          i32.const 1
          i32.const 4
          call $f65
          local.tee $l6
          i32.eqz
          br_if $B8
          local.get $l4
          local.get $l6
          i32.store offset=52
          local.get $l4
          i32.const 1
          i32.store offset=48
        end
        i32.const 0
        local.set $l5
        local.get $l6
        i32.const 0
        local.get $l8
        call $f58
        drop
        local.get $l4
        i32.load offset=52
        local.tee $l6
        i32.const 0
        i32.store
        local.get $l4
        i32.const 1
        i32.store offset=44
        local.get $l4
        i32.const 32
        i32.add
        local.get $p2
        i32.load offset=4
        i32.const 2
        i32.add
        call $f10
        local.tee $l9
        br_if $B8
        block $B19
          local.get $l4
          i32.const 56
          i32.add
          call $f15
          i32.const 31
          i32.and
          local.tee $l9
          i32.const 31
          i32.eq
          br_if $B19
          local.get $l4
          i32.const 68
          i32.add
          local.get $l9
          i32.const 31
          i32.xor
          local.tee $l5
          call $f25
          local.tee $l9
          br_if $B8
          local.get $l4
          i32.const 56
          i32.add
          local.get $l5
          call $f25
          local.tee $l9
          br_if $B8
        end
        local.get $l4
        i32.const 56
        i32.add
        local.get $l4
        i32.load offset=72
        local.tee $l7
        local.get $l4
        i32.load offset=60
        local.tee $l10
        i32.sub
        local.tee $l8
        i32.const 5
        i32.shl
        local.tee $l11
        call $f25
        local.tee $l9
        br_if $B8
        local.get $l10
        i32.const -1
        i32.add
        local.set $l12
        local.get $l6
        local.get $l8
        i32.const 2
        i32.shl
        i32.add
        local.set $l8
        block $B20
          loop $L21
            local.get $l4
            i32.const 68
            i32.add
            local.get $l4
            i32.const 56
            i32.add
            call $f27
            i32.const 0
            i32.lt_s
            br_if $B20
            local.get $l8
            local.get $l8
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get $l4
            i32.const 68
            i32.add
            local.get $l4
            i32.const 68
            i32.add
            local.get $l4
            i32.const 56
            i32.add
            call $f31
            local.tee $l9
            i32.eqz
            br_if $L21
            br $B8
          end
          unreachable
        end
        local.get $l4
        i32.const 56
        i32.add
        local.get $l11
        call $f26
        local.tee $l9
        br_if $B8
        block $B22
          local.get $l7
          i32.const -1
          i32.add
          local.tee $l8
          local.get $l12
          i32.le_u
          br_if $B22
          local.get $l6
          local.get $l10
          i32.const -1
          i32.xor
          local.tee $l13
          i32.const 2
          i32.shl
          i32.add
          local.set $l14
          loop $L23
            i32.const -1
            local.set $l11
            block $B24
              local.get $l4
              i32.load offset=76
              local.tee $l9
              local.get $l8
              local.tee $l15
              i32.const 2
              i32.shl
              i32.add
              local.tee $l16
              i32.load
              local.tee $l8
              local.get $l4
              i32.load offset=64
              local.get $l12
              i32.const 2
              i32.shl
              local.tee $l17
              i32.add
              i32.load
              local.tee $l18
              i32.ge_u
              br_if $B24
              local.get $l8
              i64.extend_i32_u
              i64.const 32
              i64.shl
              local.get $l9
              local.get $l7
              i32.const 2
              i32.shl
              i32.add
              i32.const -8
              i32.add
              i64.load32_u
              i64.or
              local.get $l18
              i64.extend_i32_u
              i64.div_u
              local.tee $l19
              i64.const 4294967295
              local.get $l19
              i64.const 4294967295
              i64.lt_u
              select
              i32.wrap_i64
              local.set $l11
            end
            local.get $l14
            local.get $l7
            i32.const 2
            i32.shl
            local.tee $l8
            i32.add
            local.get $l11
            i32.store
            i32.const 0
            local.set $l11
            block $B25
              local.get $l15
              i32.const 2
              i32.lt_u
              br_if $B25
              local.get $l9
              local.get $l8
              i32.add
              i32.const -12
              i32.add
              i32.load
              local.set $l11
            end
            local.get $l4
            local.get $l11
            i32.store offset=8
            local.get $l4
            local.get $l9
            local.get $l8
            i32.add
            i32.const -8
            i32.add
            i32.load
            i32.store offset=12
            local.get $l4
            local.get $l16
            i32.load
            i32.store offset=16
            local.get $l6
            local.get $l7
            local.get $l13
            i32.add
            local.tee $l16
            i32.const 2
            i32.shl
            i32.add
            local.tee $l8
            local.get $l8
            i32.load
            i32.const 1
            i32.add
            i32.store
            loop $L26
              local.get $l8
              local.get $l8
              i32.load
              i32.const -1
              i32.add
              i32.store
              local.get $l4
              i32.const 32
              i32.add
              i32.const 0
              call $f13
              local.tee $l9
              br_if $B8
              local.get $l4
              i32.load offset=64
              local.set $l9
              block $B27
                block $B28
                  local.get $l12
                  br_if $B28
                  i32.const 0
                  local.set $l7
                  br $B27
                end
                local.get $l9
                local.get $l10
                i32.const 2
                i32.shl
                i32.add
                i32.const -8
                i32.add
                i32.load
                local.set $l7
              end
              local.get $l4
              i32.load offset=40
              local.tee $l11
              local.get $l7
              i32.store
              local.get $l11
              local.get $l9
              local.get $l17
              i32.add
              i32.load
              i32.store offset=4
              local.get $l4
              i32.const 32
              i32.add
              local.get $l4
              i32.const 32
              i32.add
              local.get $l8
              i32.load
              call $f17
              local.tee $l9
              br_if $B8
              local.get $l4
              i32.const 32
              i32.add
              local.get $l4
              i32.const 20
              i32.add
              call $f27
              i32.const 0
              i32.gt_s
              br_if $L26
            end
            local.get $l4
            i32.const 32
            i32.add
            local.get $l4
            i32.const 56
            i32.add
            local.get $l8
            i32.load
            call $f17
            local.tee $l9
            br_if $B8
            local.get $l4
            i32.const 32
            i32.add
            local.get $l16
            i32.const 5
            i32.shl
            local.tee $l7
            call $f25
            local.tee $l9
            br_if $B8
            local.get $l4
            i32.const 68
            i32.add
            local.get $l4
            i32.const 68
            i32.add
            local.get $l4
            i32.const 32
            i32.add
            call $f31
            local.tee $l9
            br_if $B8
            block $B29
              local.get $l4
              i32.const 68
              i32.add
              i32.const 0
              call $f28
              i32.const -1
              i32.gt_s
              br_if $B29
              local.get $l4
              i32.const 32
              i32.add
              local.get $l4
              i32.const 56
              i32.add
              call $f11
              local.tee $l9
              br_if $B8
              local.get $l4
              i32.const 32
              i32.add
              local.get $l7
              call $f25
              local.tee $l9
              br_if $B8
              local.get $l4
              i32.const 68
              i32.add
              local.get $l4
              i32.const 68
              i32.add
              local.get $l4
              i32.const 32
              i32.add
              call $f18
              local.tee $l9
              br_if $B8
              local.get $l8
              local.get $l8
              i32.load
              i32.const -1
              i32.add
              i32.store
            end
            local.get $l15
            local.set $l7
            local.get $l15
            i32.const -1
            i32.add
            local.tee $l8
            local.get $l12
            i32.gt_u
            br_if $L23
          end
        end
        block $B30
          local.get $p0
          i32.eqz
          br_if $B30
          local.get $p0
          local.get $l4
          i32.const 44
          i32.add
          call $f11
          local.tee $l9
          br_if $B8
          local.get $p0
          local.get $p3
          i32.load
          local.get $p2
          i32.load
          i32.mul
          i32.store
        end
        block $B31
          local.get $p1
          br_if $B31
          i32.const 0
          local.set $l9
          br $B8
        end
        local.get $l4
        i32.const 68
        i32.add
        local.get $l5
        call $f26
        local.tee $l9
        br_if $B8
        local.get $l4
        local.get $p2
        i32.load
        i32.store offset=68
        local.get $p1
        local.get $l4
        i32.const 68
        i32.add
        call $f11
        local.tee $l9
        br_if $B8
        i32.const 0
        local.set $l9
        local.get $p1
        i32.const 0
        call $f28
        br_if $B8
        local.get $p1
        i32.const 1
        i32.store
      end
      block $B32
        local.get $l4
        i32.load offset=76
        local.tee $l8
        i32.eqz
        br_if $B32
        local.get $l8
        local.get $l4
        i32.load offset=72
        i32.const 2
        i32.shl
        call $f4
        local.get $l4
        i32.load offset=76
        call $f64
      end
      local.get $l4
      i32.const 0
      i32.store offset=76
      local.get $l4
      i64.const 1
      i64.store offset=68 align=4
      block $B33
        local.get $l4
        i32.load offset=64
        local.tee $l8
        i32.eqz
        br_if $B33
        local.get $l8
        local.get $l4
        i32.load offset=60
        i32.const 2
        i32.shl
        call $f4
        local.get $l4
        i32.load offset=64
        call $f64
      end
      local.get $l4
      i32.const 0
      i32.store offset=64
      local.get $l4
      i64.const 1
      i64.store offset=56 align=4
      block $B34
        local.get $l4
        i32.load offset=52
        local.tee $l8
        i32.eqz
        br_if $B34
        local.get $l8
        local.get $l4
        i32.load offset=48
        i32.const 2
        i32.shl
        call $f4
        local.get $l4
        i32.load offset=52
        call $f64
      end
      local.get $l4
      i32.const 0
      i32.store offset=52
      local.get $l4
      i64.const 1
      i64.store offset=44 align=4
      block $B35
        local.get $l4
        i32.load offset=40
        local.tee $l8
        i32.eqz
        br_if $B35
        local.get $l8
        local.get $l4
        i32.load offset=36
        i32.const 2
        i32.shl
        call $f4
        local.get $l4
        i32.load offset=40
        call $f64
      end
      local.get $l4
      i32.const 0
      i32.store offset=40
      local.get $l4
      i64.const 1
      i64.store offset=32 align=4
      local.get $l4
      i32.const 8
      i32.add
      i32.const 12
      call $f4
      local.get $l9
      local.set $l5
    end
    local.get $l4
    i32.const 80
    i32.add
    global.set $g0
    local.get $l5)
  (func $f22 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    block $B0
      block $B1
        block $B2
          local.get $p1
          br_if $B2
          local.get $p0
          i32.eqz
          br_if $B1
          block $B3
            local.get $p0
            i32.load offset=8
            local.tee $p1
            i32.eqz
            br_if $B3
            local.get $p1
            local.get $p0
            i32.load offset=4
            i32.const 2
            i32.shl
            call $f4
            local.get $p0
            i32.load offset=8
            call $f64
          end
          local.get $p0
          i32.const 0
          i32.store offset=8
          local.get $p0
          i64.const 1
          i64.store align=4
          i32.const 0
          return
        end
        local.get $p0
        i32.load offset=8
        local.set $l2
        block $B4
          local.get $p0
          i32.load offset=4
          local.tee $l3
          local.get $p1
          i32.ne
          br_if $B4
          local.get $l2
          i32.const 0
          local.get $p1
          i32.const 2
          i32.shl
          call $f58
          drop
          local.get $p0
          i32.const 1
          i32.store
          i32.const 0
          return
        end
        block $B5
          local.get $l2
          i32.eqz
          br_if $B5
          local.get $l2
          local.get $l3
          i32.const 2
          i32.shl
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        i32.const 0
        i32.store offset=8
        local.get $p0
        i64.const 1
        i64.store align=4
        i32.const -16
        local.set $l2
        local.get $p1
        i32.const 10000
        i32.gt_u
        br_if $B0
        local.get $p1
        i32.const 4
        call $f65
        local.tee $l3
        i32.eqz
        br_if $B0
        local.get $p0
        local.get $l3
        i32.store offset=8
        local.get $p0
        local.get $p1
        i32.store offset=4
      end
      i32.const 0
      local.set $l2
    end
    local.get $l2)
  (func $f23 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32)
    local.get $p0
    local.get $p2
    i32.const 2
    i32.shr_u
    local.get $p2
    i32.const 3
    i32.and
    i32.const 0
    i32.ne
    i32.add
    local.tee $l3
    call $f22
    local.set $l4
    block $B0
      local.get $p2
      i32.eqz
      br_if $B0
      local.get $l4
      br_if $B0
      local.get $p0
      i32.load offset=8
      local.get $l3
      i32.const 2
      i32.shl
      local.tee $l5
      local.get $p2
      i32.sub
      i32.add
      local.get $p1
      local.get $p2
      call $f57
      drop
      local.get $l3
      i32.eqz
      br_if $B0
      local.get $p0
      i32.load offset=8
      local.tee $p0
      local.get $p0
      local.get $l5
      i32.add
      i32.const -4
      i32.add
      local.tee $l3
      i32.gt_u
      br_if $B0
      loop $L1
        local.get $p0
        i32.load
        local.set $p2
        local.get $p0
        local.get $l3
        i32.load
        local.tee $p1
        i32.const 24
        i32.shl
        local.get $p1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get $p1
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get $p1
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get $l3
        local.get $p2
        i32.const 24
        i32.shl
        local.get $p2
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get $p2
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get $p2
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get $p0
        i32.const 4
        i32.add
        local.tee $p0
        local.get $l3
        i32.const -4
        i32.add
        local.tee $l3
        i32.le_u
        br_if $L1
      end
    end
    local.get $l4)
  (func $f24 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32)
    block $B0
      block $B1
        local.get $p2
        local.get $p0
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee $l3
        i32.gt_u
        br_if $B1
        block $B2
          local.get $p2
          local.get $l3
          i32.lt_u
          br_if $B2
          local.get $p2
          local.set $l3
          br $B0
        end
        local.get $p0
        i32.load offset=8
        local.set $l4
        local.get $p2
        local.set $l5
        block $B3
          loop $L4
            local.get $l4
            local.get $l5
            i32.const -4
            i32.and
            i32.add
            i32.load
            local.get $l5
            i32.const 3
            i32.shl
            i32.shr_u
            i32.const 255
            i32.and
            br_if $B3
            local.get $l5
            i32.const 1
            i32.add
            local.tee $l5
            local.get $l3
            i32.ne
            br_if $L4
          end
          local.get $p2
          local.set $l3
          br $B0
        end
        i32.const -8
        return
      end
      local.get $p1
      i32.const 0
      local.get $p2
      local.get $l3
      i32.sub
      call $f58
      local.get $p2
      i32.add
      local.get $l3
      i32.sub
      local.set $p1
    end
    block $B5
      local.get $l3
      br_if $B5
      i32.const 0
      return
    end
    local.get $l3
    i32.const 1
    i32.and
    local.set $l6
    local.get $p1
    local.get $l3
    i32.add
    local.set $l4
    i32.const 0
    local.set $l5
    block $B6
      local.get $l3
      i32.const 1
      i32.eq
      br_if $B6
      local.get $l3
      i32.const -2
      i32.and
      local.set $l7
      i32.const 0
      local.set $l5
      i32.const 0
      local.set $l3
      loop $L7
        local.get $l4
        local.get $l5
        i32.const -1
        i32.xor
        i32.add
        local.get $p0
        i32.load offset=8
        local.get $l5
        i32.const -4
        i32.and
        local.tee $p2
        i32.add
        i32.load
        local.get $l5
        i32.const 3
        i32.shl
        i32.const 16
        i32.and
        local.tee $p1
        i32.shr_u
        i32.store8
        local.get $l4
        local.get $l5
        i32.const -2
        i32.xor
        i32.add
        local.get $p0
        i32.load offset=8
        local.get $p2
        i32.add
        i32.load
        local.get $p1
        i32.const 8
        i32.or
        i32.shr_u
        i32.store8
        local.get $l5
        i32.const 2
        i32.add
        local.set $l5
        local.get $l3
        i32.const 2
        i32.add
        local.tee $l3
        local.get $l7
        i32.ne
        br_if $L7
      end
    end
    block $B8
      local.get $l6
      i32.eqz
      br_if $B8
      local.get $l4
      local.get $l5
      i32.const -1
      i32.xor
      i32.add
      local.get $p0
      i32.load offset=8
      local.get $l5
      i32.const -4
      i32.and
      i32.add
      i32.load
      local.get $l5
      i32.const 3
      i32.shl
      i32.shr_u
      i32.store8
    end
    i32.const 0)
  (func $f25 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32)
    block $B0
      block $B1
        local.get $p0
        i32.load offset=4
        local.tee $l2
        br_if $B1
        i32.const 0
        local.set $l3
        br $B0
      end
      local.get $p0
      i32.load offset=8
      local.set $l4
      local.get $l2
      local.set $l3
      block $B2
        loop $L3
          block $B4
            local.get $l3
            i32.const -1
            i32.add
            local.tee $l3
            br_if $B4
            local.get $l4
            i32.load
            local.set $l5
            i32.const 32
            local.set $l6
            br $B2
          end
          local.get $l4
          local.get $l3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee $l5
          i32.eqz
          br_if $L3
        end
        local.get $l3
        i32.const 5
        i32.shl
        i32.const 32
        i32.add
        local.set $l6
      end
      i32.const 0
      local.set $l3
      block $B5
        local.get $l5
        i32.const 0
        i32.lt_s
        br_if $B5
        i32.const -2147483648
        local.set $l7
        block $B6
          loop $L7
            local.get $l3
            local.tee $l4
            i32.const 30
            i32.gt_u
            br_if $B6
            local.get $l4
            i32.const 1
            i32.add
            local.set $l3
            local.get $l7
            i32.const 1
            i32.shr_u
            local.tee $l7
            local.get $l5
            i32.and
            i32.eqz
            br_if $L7
          end
        end
        local.get $l4
        i32.const -1
        i32.xor
        local.set $l3
      end
      local.get $l3
      local.get $l6
      i32.add
      local.set $l3
    end
    block $B8
      block $B9
        block $B10
          local.get $l2
          i32.const 5
          i32.shl
          local.get $l3
          local.get $p1
          i32.add
          local.tee $l3
          i32.lt_u
          br_if $B10
          local.get $l2
          local.set $l8
          br $B9
        end
        i32.const -16
        local.set $l9
        local.get $l3
        i32.const 5
        i32.shr_u
        local.get $l3
        i32.const 31
        i32.and
        i32.const 0
        i32.ne
        i32.add
        local.tee $l8
        i32.const 10000
        i32.gt_u
        br_if $B8
        block $B11
          local.get $l2
          local.get $l8
          i32.lt_u
          br_if $B11
          local.get $l2
          local.set $l8
          br $B9
        end
        local.get $l8
        i32.const 4
        call $f65
        local.tee $l3
        i32.eqz
        br_if $B8
        block $B12
          local.get $p0
          i32.load offset=8
          local.tee $l4
          i32.eqz
          br_if $B12
          local.get $l3
          local.get $l4
          local.get $l2
          i32.const 2
          i32.shl
          local.tee $l7
          call $f57
          drop
          local.get $l4
          local.get $l7
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l3
        i32.store offset=8
        local.get $p0
        local.get $l8
        i32.store offset=4
      end
      local.get $p1
      i32.const 31
      i32.and
      local.set $l4
      local.get $p1
      i32.const 5
      i32.shr_u
      local.set $l3
      block $B13
        local.get $p1
        i32.const 32
        i32.lt_u
        br_if $B13
        local.get $l8
        local.set $l7
        block $B14
          local.get $l8
          local.get $l3
          i32.le_u
          br_if $B14
          local.get $l3
          i32.const -1
          i32.xor
          local.set $l2
          local.get $p0
          i32.load offset=8
          local.set $l6
          block $B15
            block $B16
              local.get $l8
              local.get $l3
              i32.sub
              i32.const 3
              i32.and
              local.tee $l10
              br_if $B16
              local.get $l8
              local.set $l7
              br $B15
            end
            i32.const 0
            local.set $l5
            local.get $l8
            local.set $l7
            loop $L17
              local.get $l6
              local.get $l7
              i32.const 2
              i32.shl
              i32.add
              local.tee $p1
              i32.const -4
              i32.add
              local.get $p1
              local.get $l2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.store
              local.get $l7
              i32.const -1
              i32.add
              local.set $l7
              local.get $l5
              i32.const 1
              i32.add
              local.tee $l5
              local.get $l10
              i32.ne
              br_if $L17
            end
          end
          local.get $l3
          local.get $l8
          i32.sub
          i32.const -3
          i32.ge_u
          br_if $B14
          loop $L18
            local.get $l6
            local.get $l7
            i32.const 2
            i32.shl
            i32.add
            local.tee $l5
            i32.const -4
            i32.add
            local.tee $l10
            local.get $l5
            local.get $l2
            i32.const 2
            i32.shl
            local.tee $p1
            i32.add
            i32.load
            i32.store
            local.get $l5
            i32.const -8
            i32.add
            local.tee $l11
            local.get $l10
            local.get $p1
            i32.add
            i32.load
            i32.store
            local.get $l5
            i32.const -12
            i32.add
            local.tee $l10
            local.get $l11
            local.get $p1
            i32.add
            i32.load
            i32.store
            local.get $l5
            i32.const -16
            i32.add
            local.get $l10
            local.get $p1
            i32.add
            i32.load
            i32.store
            local.get $l7
            i32.const -4
            i32.add
            local.tee $l7
            local.get $l3
            i32.gt_u
            br_if $L18
          end
        end
        local.get $l7
        i32.eqz
        br_if $B13
        local.get $p0
        i32.load offset=8
        i32.const 0
        local.get $l7
        i32.const 2
        i32.shl
        call $f58
        drop
      end
      i32.const 0
      local.set $l9
      local.get $l4
      i32.eqz
      br_if $B8
      local.get $l3
      local.get $l8
      i32.ge_u
      br_if $B8
      i32.const 32
      local.get $l4
      i32.sub
      local.set $l7
      local.get $l8
      local.get $l3
      i32.sub
      local.tee $l5
      i32.const 3
      i32.and
      local.set $l11
      local.get $p0
      i32.load offset=8
      local.set $l6
      i32.const 0
      local.set $l9
      block $B19
        block $B20
          local.get $l3
          local.get $l8
          i32.sub
          i32.const -4
          i32.le_u
          br_if $B20
          i32.const 0
          local.set $l5
          br $B19
        end
        local.get $l6
        i32.const 12
        i32.add
        local.set $l8
        local.get $l6
        i32.const 8
        i32.add
        local.set $p0
        local.get $l6
        i32.const 4
        i32.add
        local.set $l12
        local.get $l5
        i32.const -4
        i32.and
        local.set $l13
        i32.const 0
        local.set $l5
        i32.const 0
        local.set $l2
        loop $L21
          local.get $l6
          local.get $l3
          i32.const 2
          i32.shl
          local.tee $p1
          i32.add
          local.tee $l10
          local.get $l10
          i32.load
          local.tee $l10
          local.get $l4
          i32.shl
          local.get $l5
          i32.or
          i32.store
          local.get $l12
          local.get $p1
          i32.add
          local.tee $l5
          local.get $l5
          i32.load
          local.tee $l5
          local.get $l4
          i32.shl
          local.get $l10
          local.get $l7
          i32.shr_u
          i32.or
          i32.store
          local.get $p0
          local.get $p1
          i32.add
          local.tee $l10
          local.get $l10
          i32.load
          local.tee $l10
          local.get $l4
          i32.shl
          local.get $l5
          local.get $l7
          i32.shr_u
          i32.or
          i32.store
          local.get $l8
          local.get $p1
          i32.add
          local.tee $l5
          local.get $l5
          i32.load
          local.tee $l5
          local.get $l4
          i32.shl
          local.get $l10
          local.get $l7
          i32.shr_u
          i32.or
          i32.store
          local.get $l3
          i32.const 4
          i32.add
          local.set $l3
          local.get $l5
          local.get $l7
          i32.shr_u
          local.set $l5
          local.get $l2
          i32.const 4
          i32.add
          local.tee $l2
          local.get $l13
          i32.ne
          br_if $L21
        end
      end
      local.get $l11
      i32.eqz
      br_if $B8
      i32.const 0
      local.set $p1
      loop $L22
        local.get $l6
        local.get $l3
        i32.const 2
        i32.shl
        i32.add
        local.tee $l2
        local.get $l2
        i32.load
        local.tee $l2
        local.get $l4
        i32.shl
        local.get $l5
        i32.or
        i32.store
        local.get $l3
        i32.const 1
        i32.add
        local.set $l3
        local.get $l2
        local.get $l7
        i32.shr_u
        local.set $l5
        local.get $p1
        i32.const 1
        i32.add
        local.tee $p1
        local.get $l11
        i32.ne
        br_if $L22
      end
    end
    local.get $l9)
  (func $f26 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32)
    block $B0
      block $B1
        local.get $p1
        i32.const 5
        i32.shr_u
        local.tee $l2
        local.get $p0
        i32.load offset=4
        local.tee $l3
        i32.gt_u
        br_if $B1
        local.get $p1
        i32.const 31
        i32.and
        local.tee $l4
        i32.eqz
        br_if $B0
        local.get $l2
        local.get $l3
        i32.ne
        br_if $B0
      end
      block $B2
        block $B3
          local.get $l3
          i32.eqz
          br_if $B3
          local.get $l3
          i32.const 2
          i32.shl
          local.set $l4
          local.get $p0
          i32.load offset=8
          local.set $l3
          br $B2
        end
        block $B4
          i32.const 1
          i32.const 4
          call $f65
          local.tee $l3
          br_if $B4
          i32.const -16
          return
        end
        block $B5
          local.get $p0
          i32.load offset=8
          local.tee $l4
          i32.eqz
          br_if $B5
          local.get $l4
          i32.const 0
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l3
        i32.store offset=8
        local.get $p0
        i32.const 1
        i32.store offset=4
        i32.const 4
        local.set $l4
      end
      local.get $l3
      i32.const 0
      local.get $l4
      call $f58
      drop
      local.get $p0
      i32.load offset=8
      i32.const 0
      i32.store
      local.get $p0
      i32.const 1
      i32.store
      i32.const 0
      return
    end
    block $B6
      local.get $p1
      i32.const 32
      i32.lt_u
      br_if $B6
      local.get $l3
      local.get $l2
      i32.sub
      local.set $l5
      block $B7
        local.get $l3
        local.get $l2
        i32.eq
        br_if $B7
        local.get $l5
        i32.const 3
        i32.and
        local.set $l6
        local.get $p0
        i32.load offset=8
        local.set $l7
        i32.const 0
        local.set $l8
        i32.const 0
        local.set $p1
        block $B8
          local.get $l2
          local.get $l3
          i32.sub
          i32.const -4
          i32.gt_u
          br_if $B8
          local.get $l5
          i32.const -4
          i32.and
          local.set $l9
          i32.const 0
          local.set $p1
          i32.const 0
          local.set $l10
          loop $L9
            local.get $l7
            local.get $p1
            i32.const 2
            i32.shl
            i32.add
            local.tee $l11
            local.get $l11
            local.get $l2
            i32.const 2
            i32.shl
            local.tee $l12
            i32.add
            i32.load
            i32.store
            local.get $l11
            i32.const 4
            i32.add
            local.tee $l13
            local.get $l13
            local.get $l12
            i32.add
            i32.load
            i32.store
            local.get $l11
            i32.const 8
            i32.add
            local.tee $l13
            local.get $l13
            local.get $l12
            i32.add
            i32.load
            i32.store
            local.get $l11
            i32.const 12
            i32.add
            local.tee $l11
            local.get $l11
            local.get $l12
            i32.add
            i32.load
            i32.store
            local.get $p1
            i32.const 4
            i32.add
            local.set $p1
            local.get $l10
            i32.const 4
            i32.add
            local.tee $l10
            local.get $l9
            i32.ne
            br_if $L9
          end
        end
        local.get $l6
        i32.eqz
        br_if $B7
        loop $L10
          local.get $l7
          local.get $p1
          i32.const 2
          i32.shl
          i32.add
          local.tee $l11
          local.get $l11
          local.get $l2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get $p1
          i32.const 1
          i32.add
          local.set $p1
          local.get $l8
          i32.const 1
          i32.add
          local.tee $l8
          local.get $l6
          i32.ne
          br_if $L10
        end
      end
      local.get $l5
      local.get $l3
      i32.ge_u
      br_if $B6
      local.get $p0
      i32.load offset=8
      local.get $l5
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      local.get $l2
      i32.const 2
      i32.shl
      call $f58
      drop
    end
    i32.const 0
    local.set $l5
    block $B11
      local.get $l3
      i32.eqz
      br_if $B11
      local.get $l4
      i32.eqz
      br_if $B11
      local.get $l3
      i32.const 3
      i32.and
      local.set $l7
      i32.const 32
      local.get $l4
      i32.sub
      local.set $p1
      local.get $p0
      i32.load offset=8
      local.set $l12
      i32.const 0
      local.set $l5
      block $B12
        block $B13
          local.get $l3
          i32.const 4
          i32.ge_u
          br_if $B13
          i32.const 0
          local.set $l11
          br $B12
        end
        local.get $l12
        i32.const -12
        i32.add
        local.set $l10
        local.get $l12
        i32.const -8
        i32.add
        local.set $l13
        local.get $l12
        i32.const -4
        i32.add
        local.set $l6
        local.get $l3
        i32.const -4
        i32.and
        local.set $l9
        i32.const 0
        local.set $l11
        i32.const 0
        local.set $l2
        loop $L14
          local.get $l6
          local.get $l3
          i32.const 2
          i32.shl
          local.tee $p0
          i32.add
          local.tee $l8
          local.get $l8
          i32.load
          local.tee $l8
          local.get $l4
          i32.shr_u
          local.get $l11
          i32.or
          i32.store
          local.get $l13
          local.get $p0
          i32.add
          local.tee $l11
          local.get $l11
          i32.load
          local.tee $l11
          local.get $l4
          i32.shr_u
          local.get $l8
          local.get $p1
          i32.shl
          i32.or
          i32.store
          local.get $l10
          local.get $p0
          i32.add
          local.tee $p0
          local.get $p0
          i32.load
          local.tee $p0
          local.get $l4
          i32.shr_u
          local.get $l11
          local.get $p1
          i32.shl
          i32.or
          i32.store
          local.get $l12
          local.get $l3
          i32.const -4
          i32.add
          local.tee $l3
          i32.const 2
          i32.shl
          i32.add
          local.tee $l11
          local.get $l11
          i32.load
          local.tee $l11
          local.get $l4
          i32.shr_u
          local.get $p0
          local.get $p1
          i32.shl
          i32.or
          i32.store
          local.get $l11
          local.get $p1
          i32.shl
          local.set $l11
          local.get $l2
          i32.const 4
          i32.add
          local.tee $l2
          local.get $l9
          i32.ne
          br_if $L14
        end
      end
      local.get $l7
      i32.eqz
      br_if $B11
      i32.const 0
      local.set $p0
      loop $L15
        local.get $l12
        local.get $l3
        i32.const -1
        i32.add
        local.tee $l3
        i32.const 2
        i32.shl
        i32.add
        local.tee $l2
        local.get $l2
        i32.load
        local.tee $l2
        local.get $l4
        i32.shr_u
        local.get $l11
        i32.or
        i32.store
        local.get $l2
        local.get $p1
        i32.shl
        local.set $l11
        local.get $p0
        i32.const 1
        i32.add
        local.tee $p0
        local.get $l7
        i32.ne
        br_if $L15
      end
    end
    local.get $l5)
  (func $f27 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32)
    i32.const 0
    local.set $l2
    i32.const 0
    local.set $l3
    block $B0
      local.get $p0
      i32.load offset=4
      local.tee $l4
      i32.eqz
      br_if $B0
      local.get $p0
      i32.load offset=8
      i32.const -4
      i32.add
      local.set $l5
      loop $L1
        block $B2
          local.get $l5
          local.get $l4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if $B2
          local.get $l4
          local.set $l3
          br $B0
        end
        local.get $l4
        i32.const -1
        i32.add
        local.tee $l4
        br_if $L1
      end
      i32.const 0
      local.set $l3
    end
    block $B3
      local.get $p1
      i32.load offset=4
      local.tee $l4
      i32.eqz
      br_if $B3
      local.get $p1
      i32.load offset=8
      i32.const -4
      i32.add
      local.set $l5
      loop $L4
        block $B5
          local.get $l5
          local.get $l4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if $B5
          local.get $l4
          local.set $l2
          br $B3
        end
        local.get $l4
        i32.const -1
        i32.add
        local.tee $l4
        br_if $L4
      end
    end
    block $B6
      local.get $l2
      local.get $l3
      i32.or
      br_if $B6
      i32.const 0
      return
    end
    block $B7
      local.get $l3
      local.get $l2
      i32.le_u
      br_if $B7
      local.get $p0
      i32.load
      return
    end
    block $B8
      local.get $l2
      local.get $l3
      i32.le_u
      br_if $B8
      i32.const 0
      local.get $p1
      i32.load
      i32.sub
      return
    end
    i32.const 1
    local.set $l4
    local.get $p1
    i32.load
    local.set $l5
    block $B9
      block $B10
        block $B11
          local.get $p0
          i32.load
          local.tee $l2
          i32.const 1
          i32.lt_s
          br_if $B11
          local.get $l5
          i32.const 0
          i32.ge_s
          br_if $B10
          br $B9
        end
        local.get $l2
        i32.eqz
        br_if $B10
        i32.const -1
        local.set $l4
        local.get $l5
        i32.const 0
        i32.gt_s
        br_if $B9
      end
      loop $L12
        block $B13
          local.get $l3
          br_if $B13
          i32.const 0
          return
        end
        block $B14
          local.get $p0
          i32.load offset=8
          local.get $l3
          i32.const -1
          i32.add
          local.tee $l3
          i32.const 2
          i32.shl
          local.tee $l4
          i32.add
          i32.load
          local.tee $l5
          local.get $p1
          i32.load offset=8
          local.get $l4
          i32.add
          i32.load
          local.tee $l4
          i32.le_u
          br_if $B14
          local.get $l2
          return
        end
        local.get $l5
        local.get $l4
        i32.ge_u
        br_if $L12
      end
      i32.const 0
      local.get $l2
      i32.sub
      local.set $l4
    end
    local.get $l4)
  (func $f28 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32)
    i32.const 0
    local.set $l2
    block $B0
      local.get $p0
      i32.load offset=4
      local.tee $l3
      i32.eqz
      br_if $B0
      local.get $p0
      i32.load offset=8
      i32.const -4
      i32.add
      local.set $l2
      loop $L1
        block $B2
          local.get $l2
          local.get $l3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if $B2
          local.get $l3
          local.set $l2
          br $B0
        end
        local.get $l3
        i32.const -1
        i32.add
        local.tee $l3
        br_if $L1
      end
      i32.const 0
      local.set $l2
    end
    block $B3
      local.get $l2
      local.get $p1
      i32.const 0
      i32.ne
      local.tee $l3
      i32.or
      br_if $B3
      i32.const 0
      return
    end
    block $B4
      local.get $l2
      local.get $l3
      i32.le_u
      br_if $B4
      local.get $p0
      i32.load
      return
    end
    block $B5
      local.get $l2
      local.get $l3
      i32.ge_u
      br_if $B5
      i32.const -1
      i32.const 1
      local.get $p1
      i32.const -1
      i32.gt_s
      select
      return
    end
    i32.const 1
    local.set $l3
    block $B6
      block $B7
        block $B8
          local.get $p0
          i32.load
          local.tee $l4
          i32.const 1
          i32.lt_s
          br_if $B8
          local.get $p1
          i32.const -1
          i32.gt_s
          br_if $B7
          br $B6
        end
        local.get $p1
        i32.const 0
        i32.lt_s
        br_if $B7
        i32.const -1
        local.set $l3
        local.get $l4
        br_if $B6
      end
      local.get $p1
      local.get $p1
      i32.const 31
      i32.shr_s
      local.tee $l3
      i32.xor
      local.get $l3
      i32.sub
      local.set $l3
      loop $L9
        block $B10
          local.get $l2
          br_if $B10
          i32.const 0
          return
        end
        block $B11
          local.get $p0
          i32.load offset=8
          local.get $l2
          i32.const -1
          i32.add
          local.tee $l2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee $p1
          local.get $l3
          i32.le_u
          br_if $B11
          local.get $l4
          return
        end
        local.get $p1
        local.get $l3
        i32.ge_u
        br_if $L9
      end
      i32.const 0
      local.get $l4
      i32.sub
      local.set $l3
    end
    local.get $l3)
  (func $f29 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32)
    local.get $p0
    local.get $p2
    i32.eq
    local.set $l3
    block $B0
      block $B1
        local.get $p1
        local.get $p0
        i32.eq
        br_if $B1
        local.get $l3
        br_if $B1
        local.get $p0
        local.get $p1
        call $f11
        local.tee $l4
        br_if $B0
      end
      local.get $p0
      i32.const 1
      i32.store
      block $B2
        local.get $p1
        local.get $p2
        local.get $l3
        select
        local.tee $l5
        i32.load offset=4
        local.tee $l6
        i32.eqz
        br_if $B2
        local.get $l5
        i32.load offset=8
        i32.const -4
        i32.add
        local.set $l3
        i32.const 0
        local.set $p2
        local.get $l6
        local.set $p1
        block $B3
          loop $L4
            local.get $l3
            local.get $p1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br_if $B3
            local.get $p2
            i32.const 1
            i32.add
            local.set $p2
            local.get $p1
            i32.const -1
            i32.add
            local.tee $p1
            br_if $L4
            br $B2
          end
          unreachable
        end
        i32.const -16
        local.set $l4
        local.get $p1
        i32.const 10000
        i32.gt_u
        br_if $B0
        block $B5
          block $B6
            local.get $p0
            i32.load offset=4
            local.tee $l7
            local.get $p1
            i32.ge_u
            br_if $B6
            local.get $p1
            i32.const 4
            call $f65
            local.tee $l8
            i32.eqz
            br_if $B0
            block $B7
              local.get $p0
              i32.load offset=8
              local.tee $l3
              i32.eqz
              br_if $B7
              local.get $l8
              local.get $l3
              local.get $l7
              i32.const 2
              i32.shl
              local.tee $l9
              call $f57
              drop
              local.get $l3
              local.get $l9
              call $f4
              local.get $p0
              i32.load offset=8
              call $f64
            end
            local.get $p0
            local.get $l8
            i32.store offset=8
            local.get $p0
            local.get $p1
            i32.store offset=4
            local.get $p1
            local.set $l7
            br $B5
          end
          local.get $p0
          i32.load offset=8
          local.set $l8
        end
        local.get $p1
        i32.const 1
        i32.and
        local.set $l10
        local.get $l5
        i32.load offset=8
        local.set $l3
        block $B8
          block $B9
            local.get $l6
            local.get $p2
            i32.const 1
            i32.add
            i32.ne
            br_if $B9
            i32.const 0
            local.set $l5
            local.get $l8
            local.set $p2
            br $B8
          end
          local.get $p1
          i32.const 16382
          i32.and
          local.set $l11
          i32.const 0
          local.set $l5
          local.get $l8
          local.set $p2
          i32.const 0
          local.set $l6
          loop $L10
            local.get $p2
            local.get $p2
            i32.load
            local.tee $l9
            local.get $l5
            i32.add
            local.tee $l5
            local.get $l3
            i32.load
            i32.add
            local.tee $l12
            i32.store
            local.get $p2
            local.get $p2
            i32.load offset=4
            local.tee $l13
            local.get $l12
            local.get $l5
            i32.lt_u
            local.get $l5
            local.get $l9
            i32.lt_u
            i32.add
            i32.add
            local.tee $l5
            local.get $l3
            i32.load offset=4
            i32.add
            local.tee $l9
            i32.store offset=4
            local.get $l9
            local.get $l5
            i32.lt_u
            local.get $l5
            local.get $l13
            i32.lt_u
            i32.add
            local.set $l5
            local.get $p2
            i32.const 8
            i32.add
            local.set $p2
            local.get $l3
            i32.const 8
            i32.add
            local.set $l3
            local.get $l6
            i32.const 2
            i32.add
            local.tee $l6
            local.get $l11
            i32.ne
            br_if $L10
          end
        end
        block $B11
          local.get $l10
          i32.eqz
          br_if $B11
          local.get $p2
          local.get $p2
          i32.load
          local.tee $l6
          local.get $l5
          i32.add
          local.tee $l5
          local.get $l3
          i32.load
          i32.add
          local.tee $l3
          i32.store
          local.get $l3
          local.get $l5
          i32.lt_u
          local.get $l5
          local.get $l6
          i32.lt_u
          i32.add
          local.set $l5
          local.get $p2
          i32.const 4
          i32.add
          local.set $p2
        end
        local.get $l5
        i32.eqz
        br_if $B2
        local.get $p1
        i32.const 1
        i32.add
        local.set $l3
        block $B12
          block $B13
            local.get $p1
            local.get $l7
            i32.ge_u
            br_if $B13
            local.get $l8
            local.set $l6
            br $B12
          end
          local.get $p1
          i32.const 10000
          i32.eq
          br_if $B0
          block $B14
            block $B15
              local.get $l7
              local.get $p1
              i32.le_u
              br_if $B15
              local.get $l8
              local.set $l6
              br $B14
            end
            local.get $l3
            i32.const 4
            call $f65
            local.tee $l6
            i32.eqz
            br_if $B0
            block $B16
              local.get $l8
              i32.eqz
              br_if $B16
              local.get $l6
              local.get $l8
              local.get $l7
              i32.const 2
              i32.shl
              local.tee $p2
              call $f57
              drop
              local.get $l8
              local.get $p2
              call $f4
              local.get $p0
              i32.load offset=8
              call $f64
            end
            local.get $p0
            local.get $l6
            i32.store offset=8
            local.get $p0
            local.get $l3
            i32.store offset=4
            local.get $l3
            local.set $l7
          end
          local.get $l6
          local.get $p1
          i32.const 2
          i32.shl
          i32.add
          local.set $p2
        end
        local.get $p2
        local.get $p2
        i32.load
        local.tee $p1
        local.get $l5
        i32.add
        local.tee $l5
        i32.store
        local.get $l5
        local.get $p1
        i32.ge_u
        br_if $B2
        local.get $l6
        local.set $l9
        loop $L17
          local.get $l3
          i32.const 1
          i32.add
          local.set $p1
          block $B18
            block $B19
              local.get $l3
              local.get $l7
              i32.ge_u
              br_if $B19
              local.get $p2
              i32.const 4
              i32.add
              local.set $p2
              br $B18
            end
            local.get $p1
            i32.const 10000
            i32.gt_u
            br_if $B0
            block $B20
              local.get $l7
              local.get $p1
              i32.ge_u
              br_if $B20
              local.get $p1
              i32.const 4
              call $f65
              local.tee $l6
              i32.eqz
              br_if $B0
              block $B21
                local.get $l9
                i32.eqz
                br_if $B21
                local.get $l6
                local.get $l9
                local.get $l7
                i32.const 2
                i32.shl
                local.tee $p2
                call $f57
                drop
                local.get $l9
                local.get $p2
                call $f4
                local.get $p0
                i32.load offset=8
                call $f64
              end
              local.get $p0
              local.get $l6
              i32.store offset=8
              local.get $p0
              local.get $p1
              i32.store offset=4
              local.get $p1
              local.set $l7
            end
            local.get $l6
            local.get $l3
            i32.const 2
            i32.shl
            i32.add
            local.set $p2
            local.get $l6
            local.set $l9
          end
          local.get $p2
          local.get $p2
          i32.load
          i32.const 1
          i32.add
          local.tee $l5
          i32.store
          local.get $p1
          local.set $l3
          local.get $l5
          i32.eqz
          br_if $L17
        end
      end
      i32.const 0
      local.set $l4
    end
    local.get $l4)
  (func $f30 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32)
    block $B0
      block $B1
        block $B2
          local.get $p2
          i32.load offset=4
          local.tee $l3
          i32.eqz
          br_if $B2
          local.get $p2
          i32.load offset=8
          i32.const -4
          i32.add
          local.set $l4
          loop $L3
            local.get $l4
            local.get $l3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br_if $B1
            local.get $l3
            i32.const -1
            i32.add
            local.tee $l3
            br_if $L3
          end
        end
        local.get $p1
        i32.const 4
        i32.add
        local.set $l5
        local.get $p1
        i32.load offset=4
        local.set $l4
        i32.const 0
        local.set $l3
        i32.const 1
        local.set $l6
        br $B0
      end
      block $B4
        local.get $l3
        local.get $p1
        i32.load offset=4
        local.tee $l4
        i32.le_u
        br_if $B4
        i32.const -10
        return
      end
      local.get $p1
      i32.const 4
      i32.add
      local.set $l5
      i32.const 0
      local.set $l6
    end
    i32.const -16
    local.set $l7
    block $B5
      local.get $l4
      i32.const 10000
      i32.gt_u
      br_if $B5
      block $B6
        block $B7
          local.get $p0
          i32.load offset=4
          local.tee $l8
          local.get $l4
          i32.lt_u
          br_if $B7
          local.get $l4
          local.set $l5
          br $B6
        end
        local.get $l4
        i32.const 4
        call $f65
        local.tee $l9
        i32.eqz
        br_if $B5
        block $B8
          local.get $p0
          i32.load offset=8
          local.tee $l7
          i32.eqz
          br_if $B8
          local.get $l9
          local.get $l7
          local.get $l8
          i32.const 2
          i32.shl
          local.tee $l8
          call $f57
          drop
          local.get $l7
          local.get $l8
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l9
        i32.store offset=8
        local.get $p0
        local.get $l4
        i32.store offset=4
        local.get $l5
        i32.load
        local.set $l5
        local.get $l4
        local.set $l8
      end
      block $B9
        local.get $l5
        local.get $l3
        i32.le_u
        br_if $B9
        local.get $p0
        i32.load offset=8
        local.get $l3
        i32.const 2
        i32.shl
        local.tee $l4
        i32.add
        local.get $p1
        i32.load offset=8
        local.get $l4
        i32.add
        local.get $l5
        local.get $l3
        i32.sub
        i32.const 2
        i32.shl
        call $f57
        drop
        local.get $p1
        i32.load offset=4
        local.set $l5
        local.get $p0
        i32.load offset=4
        local.set $l8
      end
      block $B10
        local.get $l8
        local.get $l5
        i32.le_u
        br_if $B10
        local.get $p0
        i32.load offset=8
        local.get $l5
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        local.get $l8
        local.get $l5
        i32.sub
        i32.const 2
        i32.shl
        call $f58
        drop
      end
      block $B11
        local.get $l6
        br_if $B11
        local.get $p2
        i32.load offset=8
        local.set $l7
        local.get $p1
        i32.load offset=8
        local.set $l8
        local.get $p0
        i32.load offset=8
        local.set $l5
        local.get $l3
        i32.const 1
        i32.and
        local.set $l10
        block $B12
          block $B13
            local.get $l3
            i32.const 1
            i32.ne
            br_if $B13
            i32.const 0
            local.set $p2
            i32.const 0
            local.set $p1
            br $B12
          end
          local.get $l3
          i32.const -2
          i32.and
          local.set $l11
          i32.const 0
          local.set $p2
          i32.const 0
          local.set $p1
          i32.const 0
          local.set $l6
          loop $L14
            local.get $l5
            local.get $p2
            i32.const 2
            i32.shl
            local.tee $l4
            i32.add
            local.get $l8
            local.get $l4
            i32.add
            i32.load
            local.tee $l9
            local.get $p1
            i32.sub
            local.tee $l12
            local.get $l7
            local.get $l4
            i32.add
            i32.load
            local.tee $l13
            i32.sub
            i32.store
            local.get $l5
            local.get $l4
            i32.const 4
            i32.or
            local.tee $l4
            i32.add
            local.get $l8
            local.get $l4
            i32.add
            i32.load
            local.tee $l14
            local.get $l12
            local.get $l13
            i32.lt_u
            local.get $l9
            local.get $p1
            i32.lt_u
            i32.add
            local.tee $p1
            i32.sub
            local.tee $l9
            local.get $l7
            local.get $l4
            i32.add
            i32.load
            local.tee $l4
            i32.sub
            i32.store
            local.get $l9
            local.get $l4
            i32.lt_u
            local.get $l14
            local.get $p1
            i32.lt_u
            i32.add
            local.set $p1
            local.get $p2
            i32.const 2
            i32.add
            local.set $p2
            local.get $l6
            i32.const 2
            i32.add
            local.tee $l6
            local.get $l11
            i32.ne
            br_if $L14
          end
        end
        block $B15
          local.get $l10
          i32.eqz
          br_if $B15
          local.get $l5
          local.get $p2
          i32.const 2
          i32.shl
          local.tee $l4
          i32.add
          local.get $l8
          local.get $l4
          i32.add
          i32.load
          local.tee $p2
          local.get $p1
          i32.sub
          local.tee $l8
          local.get $l7
          local.get $l4
          i32.add
          i32.load
          local.tee $l4
          i32.sub
          i32.store
          local.get $l8
          local.get $l4
          i32.lt_u
          local.get $p2
          local.get $p1
          i32.lt_u
          i32.add
          local.set $p1
        end
        local.get $p1
        i32.eqz
        br_if $B11
        block $B16
          local.get $l3
          local.get $p0
          i32.load offset=4
          local.tee $p1
          i32.ge_u
          br_if $B16
          loop $L17
            local.get $l5
            local.get $l3
            i32.const 2
            i32.shl
            i32.add
            local.tee $l4
            i32.load
            br_if $B16
            local.get $l4
            i32.const -1
            i32.store
            i32.const -10
            local.set $l7
            local.get $l3
            i32.const 1
            i32.add
            local.tee $l3
            local.get $p1
            i32.ne
            br_if $L17
            br $B5
          end
          unreachable
        end
        block $B18
          local.get $l3
          local.get $p1
          i32.ne
          br_if $B18
          i32.const -10
          return
        end
        local.get $l5
        local.get $l3
        i32.const 2
        i32.shl
        i32.add
        local.tee $l3
        local.get $l3
        i32.load
        i32.const -1
        i32.add
        i32.store
      end
      local.get $p0
      i32.const 1
      i32.store
      i32.const 0
      local.set $l7
    end
    local.get $l7)
  (func $f31 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32)
    block $B0
      block $B1
        block $B2
          block $B3
            local.get $p2
            i32.load
            local.get $p1
            i32.load
            local.tee $l3
            i32.mul
            i32.const 1
            i32.lt_s
            br_if $B3
            i32.const 0
            local.set $l4
            i32.const 0
            local.set $l5
            block $B4
              local.get $p1
              i32.load offset=4
              local.tee $l6
              i32.eqz
              br_if $B4
              local.get $p1
              i32.load offset=8
              i32.const -4
              i32.add
              local.set $l5
              loop $L5
                block $B6
                  local.get $l5
                  local.get $l6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B6
                  local.get $l6
                  local.set $l5
                  br $B4
                end
                local.get $l6
                i32.const -1
                i32.add
                local.tee $l6
                br_if $L5
              end
              i32.const 0
              local.set $l5
            end
            block $B7
              local.get $p2
              i32.load offset=4
              local.tee $l6
              i32.eqz
              br_if $B7
              local.get $p2
              i32.load offset=8
              i32.const -4
              i32.add
              local.set $l7
              loop $L8
                block $B9
                  local.get $l7
                  local.get $l6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B9
                  local.get $l6
                  local.set $l4
                  br $B7
                end
                local.get $l6
                i32.const -1
                i32.add
                local.tee $l6
                br_if $L8
              end
            end
            local.get $l5
            local.get $l4
            i32.gt_u
            br_if $B2
            local.get $l4
            local.get $l5
            i32.or
            i32.eqz
            br_if $B2
            block $B10
              local.get $l4
              local.get $l5
              i32.gt_u
              br_if $B10
              loop $L11
                local.get $l5
                i32.eqz
                br_if $B2
                local.get $p1
                i32.load offset=8
                local.get $l5
                i32.const -1
                i32.add
                local.tee $l5
                i32.const 2
                i32.shl
                local.tee $l6
                i32.add
                i32.load
                local.tee $l7
                local.get $p2
                i32.load offset=8
                local.get $l6
                i32.add
                i32.load
                local.tee $l6
                i32.gt_u
                br_if $B2
                local.get $l7
                local.get $l6
                i32.ge_u
                br_if $L11
              end
            end
            local.get $p0
            local.get $p2
            local.get $p1
            call $f30
            local.tee $l6
            br_if $B0
            i32.const 0
            local.get $l3
            i32.sub
            local.set $l3
            br $B1
          end
          local.get $p0
          local.get $p1
          local.get $p2
          call $f29
          local.tee $l6
          br_if $B0
          br $B1
        end
        local.get $p0
        local.get $p1
        local.get $p2
        call $f30
        local.tee $l6
        br_if $B0
      end
      local.get $p0
      local.get $l3
      i32.store
      i32.const 0
      local.set $l6
    end
    local.get $l6)
  (func $f32 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    i32.const 1
    i32.store offset=8
    local.get $l3
    i32.const 1
    i32.const -1
    local.get $p2
    i32.const -1
    i32.gt_s
    select
    i32.store offset=4
    local.get $l3
    local.get $p2
    local.get $p2
    i32.const 31
    i32.shr_s
    local.tee $l4
    i32.xor
    local.get $l4
    i32.sub
    i32.store
    local.get $l3
    local.get $l3
    i32.store offset=12
    local.get $p0
    local.get $p1
    local.get $l3
    i32.const 4
    i32.add
    call $f31
    local.set $p2
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0
    local.get $p2)
  (func $f33 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    i32.const 0
    i32.store offset=28
    local.get $l3
    i64.const 1
    i64.store offset=20 align=4
    local.get $l3
    i32.const 0
    i32.store offset=16
    local.get $l3
    i64.const 1
    i64.store offset=8 align=4
    block $B0
      block $B1
        local.get $p0
        local.get $p1
        i32.ne
        br_if $B1
        local.get $l3
        i32.const 20
        i32.add
        local.get $p1
        call $f11
        local.tee $l4
        br_if $B0
        local.get $l3
        i32.const 20
        i32.add
        local.set $p1
      end
      block $B2
        local.get $p0
        local.get $p2
        i32.ne
        br_if $B2
        local.get $l3
        i32.const 8
        i32.add
        local.get $p2
        call $f11
        local.tee $l4
        br_if $B0
        local.get $l3
        i32.const 8
        i32.add
        local.set $p2
      end
      i32.const 1
      local.set $l5
      i32.const 0
      local.set $l6
      block $B3
        block $B4
          local.get $p1
          i32.load offset=4
          local.tee $l7
          i32.eqz
          br_if $B4
          local.get $p1
          i32.load offset=8
          i32.const -4
          i32.add
          local.set $l4
          loop $L5
            block $B6
              local.get $l4
              local.get $l7
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if $B6
              i32.const 0
              local.set $l5
              br $B3
            end
            local.get $l7
            i32.const -1
            i32.add
            local.tee $l7
            br_if $L5
          end
        end
        i32.const 0
        local.set $l7
      end
      block $B7
        block $B8
          local.get $p2
          i32.load offset=4
          local.tee $l4
          br_if $B8
          i32.const 0
          local.set $l8
          br $B7
        end
        local.get $p2
        i32.load offset=8
        i32.const -4
        i32.add
        local.set $l6
        block $B9
          loop $L10
            block $B11
              local.get $l6
              local.get $l4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if $B11
              local.get $l4
              local.set $l6
              br $B9
            end
            local.get $l4
            i32.const -1
            i32.add
            local.tee $l4
            br_if $L10
          end
          i32.const 1
          local.set $l5
          i32.const 0
          local.set $l6
        end
        local.get $l5
        i32.eqz
        local.set $l8
      end
      i32.const -16
      local.set $l4
      local.get $l6
      local.get $l7
      i32.add
      local.tee $l5
      i32.const 10000
      i32.gt_u
      br_if $B0
      block $B12
        block $B13
          block $B14
            block $B15
              local.get $p0
              i32.load offset=4
              local.tee $l9
              local.get $l5
              i32.ge_u
              br_if $B15
              local.get $l5
              i32.const 4
              call $f65
              local.tee $l10
              i32.eqz
              br_if $B0
              block $B16
                local.get $p0
                i32.load offset=8
                local.tee $l4
                i32.eqz
                br_if $B16
                local.get $l10
                local.get $l4
                local.get $l9
                i32.const 2
                i32.shl
                local.tee $l9
                call $f57
                drop
                local.get $l4
                local.get $l9
                call $f4
                local.get $p0
                i32.load offset=8
                call $f64
              end
              local.get $p0
              local.get $l10
              i32.store offset=8
              local.get $p0
              local.get $l5
              i32.store offset=4
              br $B14
            end
            local.get $l9
            local.set $l5
            local.get $l9
            i32.eqz
            br_if $B13
          end
          local.get $l5
          i32.const 2
          i32.shl
          local.set $l4
          local.get $p0
          i32.load offset=8
          local.set $l5
          br $B12
        end
        i32.const 1
        i32.const 4
        call $f65
        local.tee $l5
        i32.eqz
        br_if $B0
        block $B17
          local.get $p0
          i32.load offset=8
          local.tee $l4
          i32.eqz
          br_if $B17
          local.get $l4
          i32.const 0
          call $f4
          local.get $p0
          i32.load offset=8
          call $f64
        end
        local.get $p0
        local.get $l5
        i32.store offset=8
        local.get $p0
        i32.const 1
        i32.store offset=4
        i32.const 4
        local.set $l4
      end
      local.get $l5
      i32.const 0
      local.get $l4
      call $f58
      drop
      local.get $p0
      i32.load offset=8
      i32.const 0
      i32.store
      i32.const 1
      local.set $l5
      local.get $p0
      i32.const 1
      i32.store
      block $B18
        local.get $l6
        i32.eqz
        br_if $B18
        loop $L19
          local.get $l7
          local.get $p1
          i32.load offset=8
          local.get $p0
          i32.load offset=8
          local.get $l6
          i32.const 2
          i32.shl
          local.tee $l4
          i32.add
          i32.const -4
          i32.add
          local.get $p2
          i32.load offset=8
          local.get $l4
          i32.add
          i32.const -4
          i32.add
          i32.load
          call $f19
          local.get $l6
          i32.const -1
          i32.add
          local.tee $l6
          br_if $L19
        end
      end
      block $B20
        local.get $l8
        i32.eqz
        br_if $B20
        local.get $p2
        i32.load
        local.get $p1
        i32.load
        i32.mul
        local.set $l5
      end
      local.get $p0
      local.get $l5
      i32.store
      i32.const 0
      local.set $l4
    end
    block $B21
      local.get $l3
      i32.load offset=16
      local.tee $l7
      i32.eqz
      br_if $B21
      local.get $l7
      local.get $l3
      i32.load offset=12
      i32.const 2
      i32.shl
      call $f4
      local.get $l3
      i32.load offset=16
      call $f64
    end
    local.get $l3
    i32.const 0
    i32.store offset=16
    local.get $l3
    i64.const 1
    i64.store offset=8 align=4
    block $B22
      local.get $l3
      i32.load offset=28
      local.tee $l7
      i32.eqz
      br_if $B22
      local.get $l7
      local.get $l3
      i32.load offset=24
      i32.const 2
      i32.shl
      call $f4
      local.get $l3
      i32.load offset=28
      call $f64
    end
    local.get $l3
    i32.const 32
    i32.add
    global.set $g0
    local.get $l4)
  (func $f34 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32)
    block $B0
      local.get $p2
      i32.load offset=4
      local.tee $l3
      i32.eqz
      br_if $B0
      local.get $p2
      i32.load offset=8
      i32.const -4
      i32.add
      local.set $l4
      block $B1
        loop $L2
          local.get $l4
          local.get $l3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br_if $B1
          local.get $l3
          i32.const -1
          i32.add
          local.tee $l3
          br_if $L2
          br $B0
        end
        unreachable
      end
      local.get $p2
      i32.load
      i32.const 0
      i32.ge_s
      br_if $B0
      i32.const -10
      return
    end
    block $B3
      i32.const 0
      local.get $p0
      local.get $p1
      local.get $p2
      call $f21
      local.tee $l3
      br_if $B3
      block $B4
        loop $L5
          local.get $p0
          i32.load offset=4
          local.tee $l3
          i32.eqz
          br_if $B4
          local.get $p0
          i32.load offset=8
          i32.const -4
          i32.add
          local.set $l4
          block $B6
            loop $L7
              local.get $l4
              local.get $l3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br_if $B6
              local.get $l3
              i32.const -1
              i32.add
              local.tee $l3
              br_if $L7
              br $B4
            end
            unreachable
          end
          local.get $p0
          i32.load
          i32.const -1
          i32.gt_s
          br_if $B4
          local.get $p0
          local.get $p0
          local.get $p2
          call $f18
          local.tee $l3
          i32.eqz
          br_if $L5
          br $B3
        end
        unreachable
      end
      loop $L8
        i32.const 0
        local.set $l3
        local.get $p0
        local.get $p2
        call $f27
        i32.const 0
        i32.lt_s
        br_if $B3
        local.get $p0
        local.get $p0
        local.get $p2
        call $f31
        local.tee $l3
        i32.eqz
        br_if $L8
      end
    end
    local.get $l3)
  (func $f35 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32)
    global.get $g0
    i32.const 848
    i32.sub
    local.tee $l5
    global.set $g0
    block $B0
      block $B1
        local.get $p3
        i32.load offset=4
        local.tee $l6
        br_if $B1
        i32.const -4
        local.set $l7
        br $B0
      end
      local.get $p3
      i32.load offset=8
      local.tee $l8
      i32.const -4
      i32.add
      local.set $l9
      local.get $l6
      local.set $l10
      block $B2
        loop $L3
          local.get $l9
          local.get $l10
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br_if $B2
          local.get $l10
          i32.const -1
          i32.add
          local.tee $l10
          br_if $L3
        end
        i32.const -4
        local.set $l7
        br $B0
      end
      i32.const -4
      local.set $l7
      local.get $p3
      i32.load
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l8
      i32.load
      local.tee $l11
      i32.const 1
      i32.and
      i32.eqz
      br_if $B0
      block $B4
        local.get $p2
        i32.load offset=4
        local.tee $l12
        i32.eqz
        br_if $B4
        local.get $p2
        i32.load offset=8
        local.tee $l13
        i32.const -4
        i32.add
        local.set $l9
        local.get $l12
        local.set $l10
        block $B5
          block $B6
            loop $L7
              local.get $l9
              local.get $l10
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br_if $B6
              local.get $l10
              i32.const -1
              i32.add
              local.tee $l10
              br_if $L7
              br $B5
            end
            unreachable
          end
          local.get $p2
          i32.load
          i32.const 0
          i32.ge_s
          br_if $B5
          i32.const -4
          local.set $l7
          br $B0
        end
        local.get $l12
        local.set $l10
        block $B8
          loop $L9
            block $B10
              local.get $l10
              i32.const -1
              i32.add
              local.tee $l10
              br_if $B10
              local.get $l13
              i32.load
              local.set $l14
              i32.const 32
              local.set $l15
              br $B8
            end
            local.get $l13
            local.get $l10
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee $l14
            i32.eqz
            br_if $L9
          end
          local.get $l10
          i32.const 5
          i32.shl
          i32.const 32
          i32.add
          local.set $l15
        end
        i32.const 0
        local.set $l9
        block $B11
          block $B12
            local.get $l14
            i32.const 0
            i32.ge_s
            br_if $B12
            i32.const -1
            local.set $l10
            br $B11
          end
          i32.const -2147483648
          local.set $l13
          loop $L13
            local.get $l9
            local.tee $l10
            i32.const 30
            i32.gt_u
            br_if $B11
            local.get $l10
            i32.const 1
            i32.add
            local.set $l9
            local.get $l13
            i32.const 1
            i32.shr_u
            local.tee $l13
            local.get $l14
            i32.and
            i32.eqz
            br_if $L13
          end
        end
        local.get $l10
        local.get $l15
        i32.sub
        i32.const -8193
        i32.ge_u
        br_if $B4
        i32.const -4
        local.set $l7
        br $B0
      end
      local.get $l6
      local.set $l10
      block $B14
        loop $L15
          block $B16
            local.get $l10
            i32.const -1
            i32.add
            local.tee $l10
            br_if $B16
            i32.const 32
            local.set $l8
            local.get $l11
            local.set $l14
            br $B14
          end
          local.get $l8
          local.get $l10
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee $l14
          i32.eqz
          br_if $L15
        end
        local.get $l10
        i32.const 5
        i32.shl
        i32.const 32
        i32.add
        local.set $l8
      end
      i32.const 0
      local.set $l9
      block $B17
        block $B18
          local.get $l14
          i32.const 0
          i32.ge_s
          br_if $B18
          i32.const -1
          local.set $l10
          br $B17
        end
        i32.const -2147483648
        local.set $l13
        loop $L19
          local.get $l9
          local.tee $l10
          i32.const 30
          i32.gt_u
          br_if $B17
          local.get $l10
          i32.const 1
          i32.add
          local.set $l9
          local.get $l13
          i32.const 1
          i32.shr_u
          local.tee $l13
          local.get $l14
          i32.and
          i32.eqz
          br_if $L19
        end
      end
      local.get $l10
      local.get $l8
      i32.sub
      i32.const -8193
      i32.lt_u
      br_if $B0
      local.get $l5
      i32.const 0
      i32.store offset=824
      local.get $l5
      i64.const 1
      i64.store offset=816 align=4
      local.get $l5
      i32.const 0
      i32.store offset=812
      local.get $l5
      i64.const 1
      i64.store offset=804 align=4
      local.get $l5
      i32.const 0
      i32.store offset=16
      local.get $l5
      i64.const 1
      i64.store offset=8 align=4
      local.get $l5
      i32.const 0
      i32.store offset=28
      local.get $l5
      i64.const 1
      i64.store offset=20 align=4
      local.get $l5
      i32.const 32
      i32.add
      i32.const 0
      i32.const 768
      call $f58
      drop
      i32.const 1
      local.set $l13
      block $B20
        local.get $l12
        i32.eqz
        br_if $B20
        local.get $p2
        i32.load offset=8
        local.set $l10
        block $B21
          loop $L22
            block $B23
              local.get $l12
              i32.const -1
              i32.add
              local.tee $l12
              br_if $B23
              local.get $l10
              i32.load
              local.set $l14
              i32.const 32
              local.set $l7
              br $B21
            end
            local.get $l10
            local.get $l12
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee $l14
            i32.eqz
            br_if $L22
          end
          local.get $l12
          i32.const 5
          i32.shl
          i32.const 32
          i32.add
          local.set $l7
        end
        i32.const 0
        local.set $l10
        block $B24
          local.get $l14
          i32.const 0
          i32.lt_s
          br_if $B24
          i32.const -2147483648
          local.set $l13
          block $B25
            loop $L26
              local.get $l10
              local.tee $l9
              i32.const 30
              i32.gt_u
              br_if $B25
              local.get $l9
              i32.const 1
              i32.add
              local.set $l10
              local.get $l13
              i32.const 1
              i32.shr_u
              local.tee $l13
              local.get $l14
              i32.and
              i32.eqz
              br_if $L26
            end
          end
          local.get $l9
          i32.const -1
          i32.xor
          local.set $l10
        end
        block $B27
          local.get $l10
          local.get $l7
          i32.add
          local.tee $l10
          i32.const 671
          i32.le_u
          br_if $B27
          i32.const 6
          local.set $l13
          br $B20
        end
        block $B28
          local.get $l10
          i32.const 239
          i32.le_u
          br_if $B28
          i32.const 5
          local.set $l13
          br $B20
        end
        block $B29
          local.get $l10
          i32.const 79
          i32.le_u
          br_if $B29
          i32.const 4
          local.set $l13
          br $B20
        end
        i32.const 3
        i32.const 1
        local.get $l10
        i32.const 23
        i32.gt_u
        select
        local.set $l13
      end
      i32.const -16
      local.set $l7
      block $B30
        local.get $l6
        i32.const 1
        i32.add
        local.tee $l10
        i32.const 10000
        i32.gt_u
        br_if $B30
        block $B31
          local.get $p0
          i32.load offset=4
          local.tee $l9
          local.get $l10
          i32.ge_u
          br_if $B31
          local.get $l10
          i32.const 4
          call $f65
          local.tee $l14
          i32.eqz
          br_if $B30
          block $B32
            local.get $p0
            i32.load offset=8
            local.tee $l7
            i32.eqz
            br_if $B32
            local.get $l14
            local.get $l7
            local.get $l9
            i32.const 2
            i32.shl
            local.tee $l9
            call $f57
            drop
            local.get $l7
            local.get $l9
            call $f4
            local.get $p0
            i32.load offset=8
            call $f64
          end
          local.get $p0
          local.get $l14
          i32.store offset=8
          local.get $p0
          local.get $l10
          i32.store offset=4
        end
        local.get $l5
        i32.const 32
        i32.add
        i32.const 12
        i32.or
        local.tee $l9
        local.get $l10
        call $f10
        local.tee $l7
        br_if $B30
        local.get $l5
        i32.const 804
        i32.add
        local.get $l10
        i32.const 1
        i32.shl
        call $f10
        local.tee $l7
        br_if $B30
        block $B33
          local.get $p1
          i32.load
          local.tee $l15
          i32.const -1
          i32.ne
          br_if $B33
          local.get $l5
          i32.const 8
          i32.add
          local.get $p1
          call $f11
          local.tee $l7
          br_if $B30
          local.get $l5
          i32.const 1
          i32.store offset=8
          local.get $l5
          i32.const 8
          i32.add
          local.set $p1
        end
        block $B34
          block $B35
            block $B36
              local.get $p4
              i32.eqz
              br_if $B36
              local.get $p4
              i32.load offset=8
              br_if $B35
            end
            local.get $l5
            i32.const 816
            i32.add
            i32.const 1
            call $f13
            local.tee $l7
            br_if $B30
            local.get $l5
            i32.const 816
            i32.add
            local.get $p3
            i32.load offset=4
            i32.const 6
            i32.shl
            call $f25
            local.tee $l7
            br_if $B30
            local.get $l5
            i32.const 816
            i32.add
            local.get $l5
            i32.const 816
            i32.add
            local.get $p3
            call $f34
            local.tee $l7
            br_if $B30
            local.get $p4
            i32.eqz
            br_if $B34
            local.get $p4
            local.get $l5
            i64.load offset=816
            i64.store align=4
            local.get $p4
            i32.const 8
            i32.add
            local.get $l5
            i32.const 816
            i32.add
            i32.const 8
            i32.add
            i32.load
            i32.store
            br $B34
          end
          local.get $l5
          i32.const 816
          i32.add
          i32.const 8
          i32.add
          local.get $p4
          i32.const 8
          i32.add
          i32.load
          i32.store
          local.get $l5
          local.get $p4
          i64.load align=4
          i64.store offset=816
        end
        block $B37
          block $B38
            local.get $p1
            local.get $p3
            call $f27
            i32.const 0
            i32.lt_s
            br_if $B38
            local.get $l9
            local.get $p1
            local.get $p3
            call $f34
            local.tee $l7
            br_if $B30
            local.get $l9
            local.get $p3
            i32.load offset=4
            i32.const 1
            i32.add
            call $f10
            local.tee $l7
            i32.eqz
            br_if $B37
            br $B30
          end
          local.get $l9
          local.get $p1
          call $f11
          local.tee $l7
          br_if $B30
        end
        local.get $l9
        local.get $l5
        i32.const 816
        i32.add
        local.get $p3
        i32.const 2
        i32.const 2
        local.get $l11
        i32.const 1
        i32.shl
        i32.const 4
        i32.add
        i32.const 8
        i32.and
        local.get $l11
        i32.add
        local.tee $l10
        local.get $l11
        i32.mul
        i32.sub
        local.get $l10
        i32.mul
        local.tee $l10
        local.get $l11
        i32.mul
        i32.sub
        local.get $l10
        i32.mul
        local.tee $l10
        local.get $l11
        i32.mul
        i32.const -2
        i32.add
        local.get $l10
        i32.mul
        local.tee $l12
        local.get $l5
        i32.const 804
        i32.add
        call $f36
        local.get $p0
        local.get $l5
        i32.const 816
        i32.add
        call $f11
        local.tee $l7
        br_if $B30
        local.get $l5
        i32.const 1
        i32.store offset=844
        local.get $l5
        i64.const 4294967297
        i64.store offset=832 align=4
        local.get $l5
        local.get $l5
        i32.const 844
        i32.add
        i32.store offset=840
        local.get $p0
        local.get $l5
        i32.const 832
        i32.add
        local.get $p3
        local.get $l12
        local.get $l5
        i32.const 804
        i32.add
        call $f36
        block $B39
          local.get $l13
          i32.const 2
          i32.lt_u
          br_if $B39
          local.get $l5
          i32.const 32
          i32.add
          i32.const 1
          local.get $l13
          i32.const -1
          i32.add
          local.tee $l8
          i32.shl
          local.tee $l6
          i32.const 12
          i32.mul
          i32.add
          local.tee $l10
          local.get $p3
          i32.load offset=4
          i32.const 1
          i32.add
          call $f10
          local.tee $l7
          br_if $B30
          local.get $l10
          local.get $l9
          call $f11
          local.tee $l7
          br_if $B30
          i32.const 0
          local.set $l14
          loop $L40
            local.get $l10
            local.get $l10
            local.get $p3
            local.get $l12
            local.get $l5
            i32.const 804
            i32.add
            call $f36
            local.get $l14
            i32.const 1
            i32.add
            local.tee $l14
            local.get $l8
            i32.ne
            br_if $L40
          end
          local.get $l6
          i32.const 1
          i32.add
          local.tee $l10
          local.get $l13
          i32.shr_u
          br_if $B39
          loop $L41
            local.get $l5
            i32.const 32
            i32.add
            local.get $l10
            local.tee $l14
            i32.const 12
            i32.mul
            i32.add
            local.tee $l10
            local.get $p3
            i32.load offset=4
            i32.const 1
            i32.add
            call $f10
            local.tee $l7
            br_if $B30
            local.get $l10
            local.get $l5
            i32.const 32
            i32.add
            local.get $l6
            i32.const 12
            i32.mul
            i32.add
            call $f11
            local.tee $l7
            br_if $B30
            local.get $l10
            local.get $l9
            local.get $p3
            local.get $l12
            local.get $l5
            i32.const 804
            i32.add
            call $f36
            local.get $l14
            local.set $l6
            local.get $l14
            i32.const 1
            i32.add
            local.tee $l10
            local.get $l13
            i32.shr_u
            i32.eqz
            br_if $L41
          end
        end
        i32.const 1
        local.get $l13
        i32.shl
        local.set $l16
        local.get $p2
        i32.load offset=4
        local.set $l8
        i32.const 0
        local.set $p1
        i32.const 0
        local.set $l10
        i32.const 0
        local.set $l11
        i32.const 0
        local.set $l14
        loop $L42
          local.get $l14
          local.set $l7
          block $B43
            local.get $l10
            br_if $B43
            block $B44
              local.get $l8
              br_if $B44
              block $B45
                local.get $l11
                i32.eqz
                br_if $B45
                i32.const 0
                local.set $l10
                loop $L46
                  local.get $p0
                  local.get $p0
                  local.get $p3
                  local.get $l12
                  local.get $l5
                  i32.const 804
                  i32.add
                  call $f36
                  block $B47
                    local.get $p1
                    i32.const 1
                    i32.shl
                    local.tee $p1
                    local.get $l16
                    i32.and
                    i32.eqz
                    br_if $B47
                    local.get $p0
                    local.get $l9
                    local.get $p3
                    local.get $l12
                    local.get $l5
                    i32.const 804
                    i32.add
                    call $f36
                  end
                  local.get $l10
                  i32.const 1
                  i32.add
                  local.tee $l10
                  local.get $l11
                  i32.ne
                  br_if $L46
                end
              end
              local.get $l5
              i32.const 1
              i32.store offset=844
              local.get $l5
              i64.const 4294967297
              i64.store offset=832 align=4
              local.get $l5
              local.get $l5
              i32.const 844
              i32.add
              i32.store offset=840
              local.get $p0
              local.get $l5
              i32.const 832
              i32.add
              local.get $p3
              local.get $l12
              local.get $l5
              i32.const 804
              i32.add
              call $f36
              i32.const 0
              local.set $l7
              local.get $l15
              i32.const -1
              i32.ne
              br_if $B30
              local.get $p2
              i32.load offset=4
              i32.eqz
              br_if $B30
              local.get $p2
              i32.load offset=8
              i32.load8_u
              i32.const 1
              i32.and
              i32.eqz
              br_if $B30
              local.get $p0
              i32.const -1
              i32.store
              local.get $p0
              local.get $p3
              local.get $p0
              call $f18
              local.set $l7
              br $B30
            end
            local.get $l8
            i32.const -1
            i32.add
            local.set $l8
            i32.const 32
            local.set $l10
          end
          i32.const 0
          local.set $l14
          local.get $p2
          i32.load offset=8
          local.get $l8
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get $l10
          i32.const -1
          i32.add
          local.tee $l10
          i32.shr_u
          i32.const 1
          i32.and
          local.tee $l6
          local.get $l7
          i32.or
          i32.eqz
          br_if $L42
          block $B48
            local.get $l7
            i32.const 1
            i32.ne
            br_if $B48
            local.get $l6
            br_if $B48
            local.get $p0
            local.get $p0
            local.get $p3
            local.get $l12
            local.get $l5
            i32.const 804
            i32.add
            call $f36
            i32.const 1
            local.set $l14
            br $L42
          end
          local.get $l6
          local.get $l13
          local.get $l11
          i32.const 1
          i32.add
          local.tee $l11
          i32.sub
          i32.shl
          local.get $p1
          i32.or
          local.set $p1
          i32.const 2
          local.set $l14
          i32.const 0
          local.set $l7
          local.get $l13
          local.get $l11
          i32.ne
          br_if $L42
          loop $L49
            local.get $p0
            local.get $p0
            local.get $p3
            local.get $l12
            local.get $l5
            i32.const 804
            i32.add
            call $f36
            local.get $l7
            i32.const 1
            i32.add
            local.tee $l7
            local.get $l13
            i32.ne
            br_if $L49
          end
          local.get $l5
          i32.const 20
          i32.add
          local.get $l5
          i32.const 32
          i32.add
          local.get $l16
          local.get $p1
          call $f37
          local.tee $l7
          br_if $B30
          local.get $p0
          local.get $l5
          i32.const 20
          i32.add
          local.get $p3
          local.get $l12
          local.get $l5
          i32.const 804
          i32.add
          call $f36
          i32.const 1
          local.set $l14
          i32.const 0
          local.set $p1
          i32.const 0
          local.set $l11
          br $L42
        end
        unreachable
      end
      block $B50
        i32.const 1
        local.get $l13
        i32.const -1
        i32.add
        i32.shl
        local.tee $l9
        local.get $l13
        i32.shr_u
        br_if $B50
        loop $L51
          block $B52
            local.get $l5
            i32.const 32
            i32.add
            local.get $l9
            i32.const 12
            i32.mul
            i32.add
            local.tee $l10
            i32.load offset=8
            local.tee $p3
            i32.eqz
            br_if $B52
            local.get $p3
            local.get $l10
            i32.load offset=4
            i32.const 2
            i32.shl
            call $f4
            local.get $l10
            i32.load offset=8
            call $f64
          end
          local.get $l10
          i32.const 0
          i32.store offset=8
          local.get $l10
          i64.const 1
          i64.store align=4
          local.get $l9
          i32.const 1
          i32.add
          local.tee $l9
          local.get $l13
          i32.shr_u
          i32.eqz
          br_if $L51
        end
      end
      block $B53
        local.get $l5
        i32.load offset=52
        local.tee $l10
        i32.eqz
        br_if $B53
        local.get $l10
        local.get $l5
        i32.load offset=48
        i32.const 2
        i32.shl
        call $f4
        local.get $l5
        i32.load offset=52
        call $f64
      end
      local.get $l5
      i32.const 0
      i32.store offset=52
      local.get $l5
      i64.const 1
      i64.store offset=44 align=4
      block $B54
        local.get $l5
        i32.load offset=812
        local.tee $l10
        i32.eqz
        br_if $B54
        local.get $l10
        local.get $l5
        i32.load offset=808
        i32.const 2
        i32.shl
        call $f4
        local.get $l10
        call $f64
      end
      block $B55
        local.get $l5
        i32.load offset=16
        local.tee $l10
        i32.eqz
        br_if $B55
        local.get $l10
        local.get $l5
        i32.load offset=12
        i32.const 2
        i32.shl
        call $f4
        local.get $l5
        i32.load offset=16
        call $f64
      end
      local.get $l5
      i32.const 0
      i32.store offset=16
      local.get $l5
      i64.const 1
      i64.store offset=8 align=4
      block $B56
        local.get $l5
        i32.load offset=28
        local.tee $l10
        i32.eqz
        br_if $B56
        local.get $l10
        local.get $l5
        i32.load offset=24
        i32.const 2
        i32.shl
        call $f4
        local.get $l5
        i32.load offset=28
        call $f64
      end
      local.get $l5
      i32.const 0
      i32.store offset=28
      local.get $l5
      i64.const 1
      i64.store offset=20 align=4
      block $B57
        local.get $p4
        i32.eqz
        br_if $B57
        local.get $p4
        i32.load offset=8
        br_if $B0
      end
      local.get $l5
      i32.load offset=824
      local.tee $l10
      i32.eqz
      br_if $B0
      local.get $l10
      local.get $l5
      i32.load offset=820
      i32.const 2
      i32.shl
      call $f4
      local.get $l5
      i32.load offset=824
      call $f64
    end
    local.get $l5
    i32.const 848
    i32.add
    global.set $g0
    local.get $l7)
  (func $f36 (type $t11) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32)
    local.get $p4
    i32.load offset=8
    i32.const 0
    local.get $p4
    i32.load offset=4
    i32.const 2
    i32.shl
    call $f58
    drop
    local.get $p4
    i32.load offset=8
    local.set $p4
    block $B0
      local.get $p2
      i32.load offset=4
      local.tee $l5
      i32.eqz
      br_if $B0
      local.get $p1
      i32.load offset=4
      local.tee $l6
      local.get $l5
      local.get $l6
      local.get $l5
      i32.lt_u
      select
      local.set $l7
      i32.const 0
      local.set $l6
      loop $L1
        local.get $p4
        i32.load
        local.set $l8
        local.get $p1
        i32.load offset=8
        local.tee $l9
        i32.load
        local.set $l10
        local.get $l7
        local.get $l9
        local.get $p4
        local.get $p0
        i32.load offset=8
        local.get $l6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee $l11
        call $f19
        local.get $l5
        local.get $p2
        i32.load offset=8
        local.get $p4
        local.get $l8
        local.get $l10
        local.get $l11
        i32.mul
        i32.add
        local.get $p3
        i32.mul
        call $f19
        local.get $p4
        local.get $l11
        i32.store
        local.get $p4
        i32.const 4
        i32.add
        local.tee $p4
        local.get $l5
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.add
        i32.const 0
        i32.store
        local.get $l6
        i32.const 1
        i32.add
        local.tee $l6
        local.get $l5
        i32.ne
        br_if $L1
      end
    end
    local.get $p0
    i32.load offset=8
    local.get $p4
    local.get $l5
    i32.const 2
    i32.shl
    local.tee $l6
    call $f57
    drop
    local.get $p4
    local.get $l6
    i32.add
    local.tee $l12
    local.get $l12
    i32.load
    i32.const 1
    i32.add
    local.tee $l11
    i32.store
    block $B2
      block $B3
        local.get $l5
        br_if $B3
        i32.const 0
        local.set $l6
        br $B2
      end
      local.get $p2
      i32.load offset=8
      local.set $l9
      local.get $l5
      i32.const 1
      i32.and
      local.set $l13
      block $B4
        block $B5
          local.get $l5
          i32.const 1
          i32.ne
          br_if $B5
          i32.const 0
          local.set $l11
          i32.const 0
          local.set $l6
          br $B4
        end
        local.get $l5
        i32.const -2
        i32.and
        local.set $l14
        i32.const 0
        local.set $l11
        i32.const 0
        local.set $l6
        i32.const 0
        local.set $l10
        loop $L6
          local.get $p4
          local.get $l11
          i32.const 2
          i32.shl
          local.tee $l8
          i32.add
          local.tee $p2
          local.get $p2
          i32.load
          local.tee $p2
          local.get $l6
          i32.sub
          local.tee $p1
          local.get $l9
          local.get $l8
          i32.add
          i32.load
          local.tee $p3
          i32.sub
          i32.store
          local.get $p4
          local.get $l8
          i32.const 4
          i32.or
          local.tee $l8
          i32.add
          local.tee $l7
          local.get $l7
          i32.load
          local.tee $l7
          local.get $p1
          local.get $p3
          i32.lt_u
          local.get $p2
          local.get $l6
          i32.lt_u
          i32.add
          local.tee $l6
          i32.sub
          local.tee $p2
          local.get $l9
          local.get $l8
          i32.add
          i32.load
          local.tee $l8
          i32.sub
          i32.store
          local.get $p2
          local.get $l8
          i32.lt_u
          local.get $l7
          local.get $l6
          i32.lt_u
          i32.add
          local.set $l6
          local.get $l11
          i32.const 2
          i32.add
          local.set $l11
          local.get $l10
          i32.const 2
          i32.add
          local.tee $l10
          local.get $l14
          i32.ne
          br_if $L6
        end
      end
      block $B7
        local.get $l13
        i32.eqz
        br_if $B7
        local.get $p4
        local.get $l11
        i32.const 2
        i32.shl
        local.tee $l11
        i32.add
        local.tee $l8
        local.get $l8
        i32.load
        local.tee $l8
        local.get $l6
        i32.sub
        local.tee $l10
        local.get $l9
        local.get $l11
        i32.add
        i32.load
        local.tee $l11
        i32.sub
        i32.store
        local.get $l10
        local.get $l11
        i32.lt_u
        local.get $l8
        local.get $l6
        i32.lt_u
        i32.add
        local.set $l6
      end
      local.get $l12
      i32.load
      local.set $l11
    end
    local.get $l12
    local.get $l11
    local.get $l6
    i32.sub
    local.tee $l6
    i32.store
    local.get $l5
    local.get $p0
    i32.load offset=8
    local.get $p4
    local.get $l6
    i32.const 255
    i32.and
    call $f6)
  (func $f37 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32)
    i32.const 0
    local.set $l4
    block $B0
      loop $L1
        local.get $p0
        local.get $p1
        local.get $l4
        i32.const 12
        i32.mul
        i32.add
        local.get $l4
        local.get $p3
        call $f5
        i32.const 255
        i32.and
        call $f7
        local.tee $l5
        br_if $B0
        local.get $l4
        i32.const 1
        i32.add
        local.tee $l4
        local.get $p2
        i32.ne
        br_if $L1
      end
    end
    local.get $l5)
  (func $f38 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $l3
    i32.const 0
    i32.store offset=28
    local.get $l3
    i64.const 1
    i64.store offset=20 align=4
    local.get $l3
    i32.const 0
    i32.store offset=16
    local.get $l3
    i64.const 1
    i64.store offset=8 align=4
    block $B0
      local.get $l3
      i32.const 20
      i32.add
      local.get $p1
      call $f11
      local.tee $l4
      br_if $B0
      local.get $l3
      i32.const 8
      i32.add
      local.get $p2
      call $f11
      local.tee $l4
      br_if $B0
      block $B1
        block $B2
          local.get $l3
          i32.load offset=24
          local.tee $l5
          br_if $B2
          i32.const 0
          local.set $l6
          br $B1
        end
        i32.const 0
        local.set $l7
        local.get $l3
        i32.load offset=28
        local.set $l8
        i32.const 0
        local.set $l9
        block $B3
          block $B4
            loop $L5
              local.get $l7
              i32.const 32
              i32.add
              local.set $l10
              local.get $l8
              local.get $l9
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set $l11
              i32.const 0
              local.set $p2
              block $B6
                loop $L7
                  block $B8
                    local.get $l11
                    local.get $p2
                    i32.shr_u
                    local.tee $l4
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if $B8
                    local.get $l7
                    local.set $l6
                    br $B1
                  end
                  local.get $l4
                  i32.const 2
                  i32.and
                  br_if $B3
                  local.get $l4
                  i32.const 4
                  i32.and
                  br_if $B4
                  local.get $l4
                  i32.const 8
                  i32.and
                  br_if $B6
                  local.get $l7
                  i32.const 4
                  i32.add
                  local.set $l7
                  local.get $p2
                  i32.const 4
                  i32.add
                  local.tee $p2
                  i32.const 32
                  i32.ne
                  br_if $L7
                end
                i32.const 0
                local.set $l6
                local.get $l10
                local.set $l7
                local.get $l9
                i32.const 1
                i32.add
                local.tee $l9
                local.get $l5
                i32.ne
                br_if $L5
                br $B1
              end
            end
            local.get $l7
            i32.const 3
            i32.or
            local.set $l6
            br $B1
          end
          local.get $l7
          i32.const 2
          i32.or
          local.set $l6
          br $B1
        end
        local.get $l7
        i32.const 1
        i32.or
        local.set $l6
      end
      block $B9
        local.get $l3
        i32.load offset=12
        local.tee $l10
        i32.eqz
        br_if $B9
        i32.const 0
        local.set $l7
        local.get $l3
        i32.load offset=16
        local.set $l8
        i32.const 0
        local.set $l9
        block $B10
          block $B11
            block $B12
              block $B13
                block $B14
                  loop $L15
                    local.get $l7
                    i32.const 32
                    i32.add
                    local.set $l12
                    local.get $l8
                    local.get $l9
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set $l11
                    i32.const 0
                    local.set $p2
                    block $B16
                      loop $L17
                        local.get $l11
                        local.get $p2
                        i32.shr_u
                        local.tee $l4
                        i32.const 1
                        i32.and
                        br_if $B12
                        local.get $l4
                        i32.const 2
                        i32.and
                        br_if $B13
                        local.get $l4
                        i32.const 4
                        i32.and
                        br_if $B14
                        local.get $l4
                        i32.const 8
                        i32.and
                        br_if $B16
                        local.get $l7
                        i32.const 4
                        i32.add
                        local.set $l7
                        local.get $p2
                        i32.const 4
                        i32.add
                        local.tee $p2
                        i32.const 32
                        i32.ne
                        br_if $L17
                      end
                      local.get $l12
                      local.set $l7
                      local.get $l9
                      i32.const 1
                      i32.add
                      local.tee $l9
                      local.get $l10
                      i32.ne
                      br_if $L15
                      br $B11
                    end
                  end
                  local.get $l7
                  i32.const 3
                  i32.or
                  local.set $l7
                  br $B12
                end
                local.get $l7
                i32.const 2
                i32.or
                local.set $l7
                br $B12
              end
              local.get $l7
              i32.const 1
              i32.or
              local.set $l7
            end
            local.get $l7
            br_if $B10
          end
          local.get $l10
          i32.const 134217727
          i32.and
          i32.eqz
          br_if $B9
          i32.const 0
          local.set $l7
          local.get $l8
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if $B9
        end
        local.get $l3
        i32.const 1
        i32.store offset=20
        local.get $l3
        i32.const 1
        i32.store offset=8
        block $B18
          local.get $l5
          i32.eqz
          br_if $B18
          loop $L19
            local.get $l3
            i32.load offset=28
            local.tee $l9
            i32.const -4
            i32.add
            local.set $p2
            local.get $l5
            local.set $l4
            block $B20
              loop $L21
                local.get $p2
                local.get $l4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                br_if $B20
                local.get $l4
                i32.const -1
                i32.add
                local.tee $l4
                br_if $L21
                br $B18
              end
              unreachable
            end
            i32.const 0
            local.set $p1
            i32.const 0
            local.set $l8
            local.get $l3
            i32.load offset=20
            i32.eqz
            br_if $B18
            block $B22
              block $B23
                block $B24
                  block $B25
                    loop $L26
                      local.get $p1
                      i32.const 32
                      i32.add
                      local.set $l10
                      local.get $l9
                      local.get $l8
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set $l11
                      i32.const 0
                      local.set $p2
                      loop $L27
                        local.get $l11
                        local.get $p2
                        i32.shr_u
                        local.tee $l4
                        i32.const 1
                        i32.and
                        br_if $B22
                        local.get $l4
                        i32.const 2
                        i32.and
                        br_if $B23
                        local.get $l4
                        i32.const 4
                        i32.and
                        br_if $B24
                        local.get $l4
                        i32.const 8
                        i32.and
                        br_if $B25
                        local.get $p1
                        i32.const 4
                        i32.add
                        local.set $p1
                        local.get $p2
                        i32.const 4
                        i32.add
                        local.tee $p2
                        i32.const 32
                        i32.ne
                        br_if $L27
                      end
                      local.get $l10
                      local.set $p1
                      local.get $l8
                      i32.const 1
                      i32.add
                      local.tee $l8
                      local.get $l5
                      i32.ne
                      br_if $L26
                    end
                    i32.const 0
                    local.set $p1
                    br $B22
                  end
                  local.get $p1
                  i32.const 3
                  i32.or
                  local.set $p1
                  br $B22
                end
                local.get $p1
                i32.const 2
                i32.or
                local.set $p1
                br $B22
              end
              local.get $p1
              i32.const 1
              i32.or
              local.set $p1
            end
            local.get $l3
            i32.const 20
            i32.add
            local.get $p1
            call $f26
            local.tee $l4
            br_if $B0
            block $B28
              block $B29
                local.get $l3
                i32.load offset=12
                local.tee $l8
                br_if $B29
                i32.const 0
                local.set $l4
                br $B28
              end
              i32.const 0
              local.set $p1
              local.get $l3
              i32.load offset=16
              local.set $l9
              i32.const 0
              local.set $l5
              block $B30
                block $B31
                  loop $L32
                    local.get $p1
                    i32.const 32
                    i32.add
                    local.set $l10
                    local.get $l9
                    local.get $l5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set $l11
                    i32.const 0
                    local.set $p2
                    block $B33
                      loop $L34
                        block $B35
                          local.get $l11
                          local.get $p2
                          i32.shr_u
                          local.tee $l4
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if $B35
                          local.get $p1
                          local.set $l4
                          br $B28
                        end
                        local.get $l4
                        i32.const 2
                        i32.and
                        br_if $B30
                        local.get $l4
                        i32.const 4
                        i32.and
                        br_if $B31
                        local.get $l4
                        i32.const 8
                        i32.and
                        br_if $B33
                        local.get $p1
                        i32.const 4
                        i32.add
                        local.set $p1
                        local.get $p2
                        i32.const 4
                        i32.add
                        local.tee $p2
                        i32.const 32
                        i32.ne
                        br_if $L34
                      end
                      i32.const 0
                      local.set $l4
                      local.get $l10
                      local.set $p1
                      local.get $l5
                      i32.const 1
                      i32.add
                      local.tee $l5
                      local.get $l8
                      i32.ne
                      br_if $L32
                      br $B28
                    end
                  end
                  local.get $p1
                  i32.const 3
                  i32.or
                  local.set $l4
                  br $B28
                end
                local.get $p1
                i32.const 2
                i32.or
                local.set $l4
                br $B28
              end
              local.get $p1
              i32.const 1
              i32.or
              local.set $l4
            end
            local.get $l3
            i32.const 8
            i32.add
            local.get $l4
            call $f26
            local.tee $l4
            br_if $B0
            i32.const 0
            local.set $l11
            i32.const 0
            local.set $p1
            block $B36
              local.get $l3
              i32.load offset=24
              local.tee $l4
              i32.eqz
              br_if $B36
              local.get $l3
              i32.load offset=28
              i32.const -4
              i32.add
              local.set $p2
              loop $L37
                block $B38
                  local.get $p2
                  local.get $l4
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B38
                  local.get $l4
                  local.set $p1
                  br $B36
                end
                local.get $l4
                i32.const -1
                i32.add
                local.tee $l4
                br_if $L37
              end
              i32.const 0
              local.set $p1
            end
            block $B39
              local.get $l3
              i32.load offset=12
              local.tee $l4
              i32.eqz
              br_if $B39
              local.get $l3
              i32.load offset=16
              i32.const -4
              i32.add
              local.set $p2
              loop $L40
                block $B41
                  local.get $p2
                  local.get $l4
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if $B41
                  local.get $l4
                  local.set $l11
                  br $B39
                end
                local.get $l4
                i32.const -1
                i32.add
                local.tee $l4
                br_if $L40
              end
            end
            block $B42
              block $B43
                block $B44
                  block $B45
                    local.get $l11
                    local.get $p1
                    i32.or
                    i32.eqz
                    br_if $B45
                    block $B46
                      block $B47
                        local.get $p1
                        local.get $l11
                        i32.le_u
                        br_if $B47
                        local.get $l3
                        i32.load offset=20
                        local.set $l11
                        br $B46
                      end
                      block $B48
                        local.get $l11
                        local.get $p1
                        i32.le_u
                        br_if $B48
                        i32.const 0
                        local.get $l3
                        i32.load offset=8
                        i32.sub
                        local.set $l11
                        br $B46
                      end
                      local.get $l3
                      i32.load offset=8
                      local.set $l4
                      block $B49
                        block $B50
                          local.get $l3
                          i32.load offset=20
                          local.tee $l11
                          i32.const 1
                          i32.lt_s
                          br_if $B50
                          local.get $l4
                          i32.const 0
                          i32.ge_s
                          br_if $B49
                          br $B45
                        end
                        local.get $l11
                        i32.eqz
                        br_if $B49
                        local.get $l4
                        i32.const 0
                        i32.gt_s
                        br_if $B44
                      end
                      local.get $l3
                      i32.load offset=16
                      local.set $l5
                      local.get $l3
                      i32.load offset=28
                      local.set $l9
                      loop $L51
                        local.get $p1
                        i32.eqz
                        br_if $B45
                        local.get $l9
                        local.get $p1
                        i32.const -1
                        i32.add
                        local.tee $p1
                        i32.const 2
                        i32.shl
                        local.tee $l4
                        i32.add
                        i32.load
                        local.tee $p2
                        local.get $l5
                        local.get $l4
                        i32.add
                        i32.load
                        local.tee $l4
                        i32.gt_u
                        br_if $B46
                        local.get $p2
                        local.get $l4
                        i32.ge_u
                        br_if $L51
                      end
                      i32.const 0
                      local.get $l11
                      i32.sub
                      local.set $l11
                    end
                    local.get $l11
                    i32.const 0
                    i32.lt_s
                    br_if $B44
                  end
                  local.get $l3
                  i32.const 20
                  i32.add
                  local.get $l3
                  i32.const 20
                  i32.add
                  local.get $l3
                  i32.const 8
                  i32.add
                  call $f30
                  local.tee $l4
                  br_if $B0
                  block $B52
                    local.get $l3
                    i32.load offset=24
                    local.tee $l4
                    br_if $B52
                    block $B53
                      i32.const 1
                      i32.const 4
                      call $f65
                      local.tee $l4
                      br_if $B53
                      i32.const -16
                      local.set $l4
                      br $B0
                    end
                    block $B54
                      local.get $l3
                      i32.load offset=28
                      local.tee $p2
                      i32.eqz
                      br_if $B54
                      local.get $p2
                      i32.const 0
                      call $f4
                      local.get $l3
                      i32.load offset=28
                      call $f64
                    end
                    local.get $l3
                    local.get $l4
                    i32.store offset=28
                    i32.const 1
                    local.set $l5
                    local.get $l3
                    i32.const 1
                    i32.store offset=24
                    local.get $l4
                    i32.const 0
                    i32.store
                    local.get $l3
                    i32.const 1
                    i32.store offset=20
                    br $B42
                  end
                  local.get $l4
                  i32.const 3
                  i32.and
                  local.set $l10
                  i32.const 0
                  local.set $l11
                  local.get $l3
                  i32.load offset=28
                  local.set $l5
                  block $B55
                    block $B56
                      local.get $l4
                      i32.const 4
                      i32.ge_u
                      br_if $B56
                      i32.const 0
                      local.set $p2
                      br $B55
                    end
                    local.get $l5
                    i32.const -12
                    i32.add
                    local.set $l12
                    local.get $l5
                    i32.const -8
                    i32.add
                    local.set $l13
                    local.get $l5
                    i32.const -4
                    i32.add
                    local.set $l14
                    local.get $l4
                    i32.const -4
                    i32.and
                    local.set $l15
                    i32.const 0
                    local.set $p2
                    i32.const 0
                    local.set $l9
                    loop $L57
                      local.get $l14
                      local.get $l4
                      i32.const 2
                      i32.shl
                      local.tee $p1
                      i32.add
                      local.tee $l8
                      local.get $l8
                      i32.load
                      local.tee $l8
                      i32.const 1
                      i32.shr_u
                      local.get $p2
                      i32.or
                      i32.store
                      local.get $l13
                      local.get $p1
                      i32.add
                      local.tee $p2
                      local.get $l8
                      i32.const 31
                      i32.shl
                      local.get $p2
                      i32.load
                      local.tee $p2
                      i32.const 1
                      i32.shr_u
                      i32.or
                      i32.store
                      local.get $l12
                      local.get $p1
                      i32.add
                      local.tee $p1
                      local.get $p2
                      i32.const 31
                      i32.shl
                      local.get $p1
                      i32.load
                      local.tee $p2
                      i32.const 1
                      i32.shr_u
                      i32.or
                      i32.store
                      local.get $l5
                      local.get $l4
                      i32.const -4
                      i32.add
                      local.tee $l4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee $p1
                      local.get $p2
                      i32.const 31
                      i32.shl
                      local.get $p1
                      i32.load
                      local.tee $p2
                      i32.const 1
                      i32.shr_u
                      i32.or
                      i32.store
                      local.get $p2
                      i32.const 31
                      i32.shl
                      local.set $p2
                      local.get $l9
                      i32.const 4
                      i32.add
                      local.tee $l9
                      local.get $l15
                      i32.ne
                      br_if $L57
                    end
                  end
                  local.get $l10
                  i32.eqz
                  br_if $B43
                  loop $L58
                    local.get $l5
                    local.get $l4
                    i32.const -1
                    i32.add
                    local.tee $l4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee $p1
                    local.get $p1
                    i32.load
                    local.tee $p1
                    i32.const 1
                    i32.shr_u
                    local.get $p2
                    i32.or
                    i32.store
                    local.get $p1
                    i32.const 31
                    i32.shl
                    local.set $p2
                    local.get $l11
                    i32.const 1
                    i32.add
                    local.tee $l11
                    local.get $l10
                    i32.ne
                    br_if $L58
                    br $B43
                  end
                  unreachable
                end
                local.get $l3
                i32.const 8
                i32.add
                local.get $l3
                i32.const 8
                i32.add
                local.get $l3
                i32.const 20
                i32.add
                call $f30
                local.tee $l4
                br_if $B0
                block $B59
                  local.get $l3
                  i32.load offset=12
                  local.tee $l4
                  br_if $B59
                  block $B60
                    i32.const 1
                    i32.const 4
                    call $f65
                    local.tee $l4
                    br_if $B60
                    i32.const -16
                    local.set $l4
                    br $B0
                  end
                  block $B61
                    local.get $l3
                    i32.load offset=16
                    local.tee $p2
                    i32.eqz
                    br_if $B61
                    local.get $p2
                    i32.const 0
                    call $f4
                    local.get $l3
                    i32.load offset=16
                    call $f64
                  end
                  local.get $l3
                  local.get $l4
                  i32.store offset=16
                  local.get $l3
                  i32.const 1
                  i32.store offset=12
                  local.get $l4
                  i32.const 0
                  i32.store
                  local.get $l3
                  i32.const 1
                  i32.store offset=8
                  br $B43
                end
                local.get $l4
                i32.const 3
                i32.and
                local.set $l10
                i32.const 0
                local.set $l11
                local.get $l3
                i32.load offset=16
                local.set $l5
                block $B62
                  block $B63
                    local.get $l4
                    i32.const 4
                    i32.ge_u
                    br_if $B63
                    i32.const 0
                    local.set $p2
                    br $B62
                  end
                  local.get $l5
                  i32.const -12
                  i32.add
                  local.set $l12
                  local.get $l5
                  i32.const -8
                  i32.add
                  local.set $l13
                  local.get $l5
                  i32.const -4
                  i32.add
                  local.set $l14
                  local.get $l4
                  i32.const -4
                  i32.and
                  local.set $l15
                  i32.const 0
                  local.set $p2
                  i32.const 0
                  local.set $l9
                  loop $L64
                    local.get $l14
                    local.get $l4
                    i32.const 2
                    i32.shl
                    local.tee $p1
                    i32.add
                    local.tee $l8
                    local.get $l8
                    i32.load
                    local.tee $l8
                    i32.const 1
                    i32.shr_u
                    local.get $p2
                    i32.or
                    i32.store
                    local.get $l13
                    local.get $p1
                    i32.add
                    local.tee $p2
                    local.get $l8
                    i32.const 31
                    i32.shl
                    local.get $p2
                    i32.load
                    local.tee $p2
                    i32.const 1
                    i32.shr_u
                    i32.or
                    i32.store
                    local.get $l12
                    local.get $p1
                    i32.add
                    local.tee $p1
                    local.get $p2
                    i32.const 31
                    i32.shl
                    local.get $p1
                    i32.load
                    local.tee $p2
                    i32.const 1
                    i32.shr_u
                    i32.or
                    i32.store
                    local.get $l5
                    local.get $l4
                    i32.const -4
                    i32.add
                    local.tee $l4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee $p1
                    local.get $p2
                    i32.const 31
                    i32.shl
                    local.get $p1
                    i32.load
                    local.tee $p2
                    i32.const 1
                    i32.shr_u
                    i32.or
                    i32.store
                    local.get $p2
                    i32.const 31
                    i32.shl
                    local.set $p2
                    local.get $l9
                    i32.const 4
                    i32.add
                    local.tee $l9
                    local.get $l15
                    i32.ne
                    br_if $L64
                  end
                end
                local.get $l10
                i32.eqz
                br_if $B43
                loop $L65
                  local.get $l5
                  local.get $l4
                  i32.const -1
                  i32.add
                  local.tee $l4
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee $p1
                  local.get $p1
                  i32.load
                  local.tee $p1
                  i32.const 1
                  i32.shr_u
                  local.get $p2
                  i32.or
                  i32.store
                  local.get $p1
                  i32.const 31
                  i32.shl
                  local.set $p2
                  local.get $l11
                  i32.const 1
                  i32.add
                  local.tee $l11
                  local.get $l10
                  i32.ne
                  br_if $L65
                end
              end
              local.get $l3
              i32.load offset=24
              local.set $l5
            end
            local.get $l5
            br_if $L19
          end
        end
        local.get $l3
        i32.const 8
        i32.add
        local.get $l7
        local.get $l6
        local.get $l7
        local.get $l6
        i32.lt_u
        select
        call $f25
        local.tee $l4
        br_if $B0
        local.get $l3
        i32.const 8
        i32.add
        local.set $p1
      end
      local.get $p0
      local.get $p1
      call $f11
      local.set $l4
    end
    block $B66
      local.get $l3
      i32.load offset=28
      local.tee $p2
      i32.eqz
      br_if $B66
      local.get $p2
      local.get $l3
      i32.load offset=24
      i32.const 2
      i32.shl
      call $f4
      local.get $l3
      i32.load offset=28
      call $f64
    end
    local.get $l3
    i32.const 0
    i32.store offset=28
    local.get $l3
    i64.const 1
    i64.store offset=20 align=4
    block $B67
      local.get $l3
      i32.load offset=16
      local.tee $p2
      i32.eqz
      br_if $B67
      local.get $p2
      local.get $l3
      i32.load offset=12
      i32.const 2
      i32.shl
      call $f4
      local.get $l3
      i32.load offset=16
      call $f64
    end
    local.get $l3
    i32.const 32
    i32.add
    global.set $g0
    local.get $l4)
  (func $f39 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32)
    block $B0
      local.get $p0
      local.get $p1
      i32.const 2
      i32.shr_u
      local.get $p1
      i32.const 3
      i32.and
      i32.const 0
      i32.ne
      i32.add
      local.tee $l4
      call $f22
      local.tee $l5
      br_if $B0
      i32.const 0
      local.set $l5
      local.get $p1
      i32.eqz
      br_if $B0
      i32.const -4
      local.set $l5
      local.get $p0
      i32.load offset=4
      local.get $l4
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.load offset=8
      i32.const 0
      local.get $l4
      i32.const 2
      i32.shl
      local.tee $l5
      local.get $p1
      i32.sub
      local.tee $l6
      call $f58
      drop
      local.get $p0
      i32.load offset=8
      local.get $l5
      i32.add
      i32.const 0
      local.get $p0
      i32.load offset=4
      local.get $l4
      i32.sub
      i32.const 2
      i32.shl
      call $f58
      drop
      local.get $p3
      local.get $p0
      i32.load offset=8
      local.get $l6
      i32.add
      local.get $p1
      local.get $p2
      call_indirect $__indirect_function_table (type $t0)
      local.tee $l5
      br_if $B0
      block $B1
        local.get $l4
        i32.eqz
        br_if $B1
        local.get $p0
        i32.load offset=8
        local.tee $l5
        local.get $l5
        local.get $l4
        i32.const 2
        i32.shl
        i32.add
        i32.const -4
        i32.add
        local.tee $p0
        i32.gt_u
        br_if $B1
        loop $L2
          local.get $l5
          i32.load
          local.set $p1
          local.get $l5
          local.get $p0
          i32.load
          local.tee $l4
          i32.const 24
          i32.shl
          local.get $l4
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get $l4
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get $l4
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store
          local.get $p0
          local.get $p1
          i32.const 24
          i32.shl
          local.get $p1
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get $p1
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get $p1
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store
          local.get $l5
          i32.const 4
          i32.add
          local.tee $l5
          local.get $p0
          i32.const -4
          i32.add
          local.tee $p0
          i32.le_u
          br_if $L2
        end
      end
      i32.const 0
      local.set $l5
    end
    local.get $l5)
  (func $f40 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32)
    global.get $g0
    i32.const 112
    i32.sub
    local.tee $l3
    global.set $g0
    block $B0
      block $B1
        local.get $p2
        i32.load offset=4
        local.tee $l4
        br_if $B1
        i32.const -4
        local.set $l4
        br $B0
      end
      local.get $p2
      i32.load offset=8
      local.tee $l5
      i32.const -4
      i32.add
      local.set $l6
      block $B2
        loop $L3
          local.get $l6
          local.get $l4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br_if $B2
          local.get $l4
          i32.const -1
          i32.add
          local.tee $l4
          br_if $L3
        end
        i32.const -4
        local.set $l4
        br $B0
      end
      local.get $p2
      i32.load
      local.set $l6
      block $B4
        block $B5
          local.get $l4
          i32.const 1
          i32.gt_u
          br_if $B5
          i32.const -4
          local.set $l4
          local.get $l6
          i32.const 0
          i32.lt_s
          br_if $B0
          local.get $l5
          i32.load
          i32.const 2
          i32.lt_u
          br_if $B0
          local.get $l6
          i32.eqz
          br_if $B0
          br $B4
        end
        local.get $l6
        i32.const 1
        i32.ge_s
        br_if $B4
        i32.const -4
        local.set $l4
        br $B0
      end
      local.get $l3
      i32.const 0
      i32.store offset=96
      local.get $l3
      i64.const 1
      i64.store offset=88 align=4
      local.get $l3
      i32.const 0
      i32.store offset=84
      local.get $l3
      i64.const 1
      i64.store offset=76 align=4
      local.get $l3
      i32.const 0
      i32.store offset=72
      local.get $l3
      i64.const 1
      i64.store offset=64 align=4
      local.get $l3
      i32.const 0
      i32.store offset=60
      local.get $l3
      i64.const 1
      i64.store offset=52 align=4
      local.get $l3
      i32.const 0
      i32.store offset=108
      local.get $l3
      i64.const 1
      i64.store offset=100 align=4
      local.get $l3
      i32.const 0
      i32.store offset=48
      local.get $l3
      i64.const 1
      i64.store offset=40 align=4
      local.get $l3
      i32.const 0
      i32.store offset=36
      local.get $l3
      i64.const 1
      i64.store offset=28 align=4
      local.get $l3
      i32.const 0
      i32.store offset=24
      local.get $l3
      i64.const 1
      i64.store offset=16 align=4
      local.get $l3
      i64.const 1
      i64.store offset=4 align=4
      local.get $l3
      i32.const 0
      i32.store offset=12
      block $B6
        local.get $l3
        i32.const 100
        i32.add
        local.get $p1
        local.get $p2
        call $f38
        local.tee $l4
        br_if $B6
        i32.const -14
        local.set $l4
        local.get $l3
        i32.load offset=104
        local.tee $l6
        i32.eqz
        br_if $B6
        local.get $l3
        i32.load offset=108
        local.tee $l7
        i32.const -4
        i32.add
        local.set $l5
        block $B7
          loop $L8
            local.get $l5
            local.get $l6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br_if $B7
            local.get $l6
            i32.const -1
            i32.add
            local.tee $l6
            br_if $L8
            br $B6
          end
          unreachable
        end
        local.get $l3
        i32.load offset=100
        local.set $l5
        block $B9
          block $B10
            local.get $l6
            i32.const 1
            i32.gt_u
            br_if $B10
            local.get $l5
            i32.const 0
            i32.lt_s
            br_if $B6
            local.get $l7
            i32.load
            local.tee $l6
            i32.const 1
            i32.gt_u
            br_if $B10
            local.get $l6
            br_if $B9
            i32.const 0
            local.get $l5
            i32.sub
            local.set $l5
          end
          local.get $l5
          br_if $B6
        end
        local.get $l3
        i32.const 88
        i32.add
        local.get $p1
        local.get $p2
        call $f34
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 76
        i32.add
        local.get $l3
        i32.const 88
        i32.add
        call $f11
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 40
        i32.add
        local.get $p2
        call $f11
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 28
        i32.add
        local.get $p2
        call $f11
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 64
        i32.add
        i32.const 1
        call $f13
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 52
        i32.add
        i32.const 0
        call $f13
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 16
        i32.add
        i32.const 0
        call $f13
        local.tee $l4
        br_if $B6
        local.get $l3
        i32.const 4
        i32.add
        i32.const 1
        call $f13
        local.tee $l4
        br_if $B6
        loop $L11
          block $B12
            local.get $l3
            i32.load offset=84
            i32.load8_u
            i32.const 1
            i32.and
            br_if $B12
            local.get $l3
            i32.const 76
            i32.add
            i32.const 1
            call $f26
            local.tee $l4
            br_if $B6
            block $B13
              block $B14
                local.get $l3
                i32.load offset=72
                i32.load8_u
                i32.const 1
                i32.and
                br_if $B14
                local.get $l3
                i32.load offset=60
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if $B13
              end
              local.get $l3
              i32.const 64
              i32.add
              local.get $l3
              i32.const 64
              i32.add
              local.get $l3
              i32.const 40
              i32.add
              call $f18
              local.tee $l4
              br_if $B6
              local.get $l3
              i32.const 52
              i32.add
              local.get $l3
              i32.const 52
              i32.add
              local.get $l3
              i32.const 88
              i32.add
              call $f31
              local.tee $l4
              br_if $B6
            end
            local.get $l3
            i32.const 64
            i32.add
            i32.const 1
            call $f26
            local.tee $l4
            br_if $B6
            local.get $l3
            i32.const 52
            i32.add
            i32.const 1
            call $f26
            local.tee $l4
            i32.eqz
            br_if $L11
            br $B6
          end
          block $B15
            loop $L16
              local.get $l3
              i32.load offset=36
              i32.load8_u
              i32.const 1
              i32.and
              br_if $B15
              local.get $l3
              i32.const 28
              i32.add
              i32.const 1
              call $f26
              local.tee $l4
              br_if $B6
              block $B17
                block $B18
                  local.get $l3
                  i32.load offset=24
                  i32.load8_u
                  i32.const 1
                  i32.and
                  br_if $B18
                  local.get $l3
                  i32.load offset=12
                  i32.load8_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if $B17
                end
                local.get $l3
                i32.const 16
                i32.add
                local.get $l3
                i32.const 16
                i32.add
                local.get $l3
                i32.const 40
                i32.add
                call $f18
                local.tee $l4
                br_if $B6
                local.get $l3
                i32.const 4
                i32.add
                local.get $l3
                i32.const 4
                i32.add
                local.get $l3
                i32.const 88
                i32.add
                call $f31
                local.tee $l4
                br_if $B6
              end
              local.get $l3
              i32.const 16
              i32.add
              i32.const 1
              call $f26
              local.tee $l4
              br_if $B6
              local.get $l3
              i32.const 4
              i32.add
              i32.const 1
              call $f26
              local.tee $l4
              i32.eqz
              br_if $L16
              br $B6
            end
            unreachable
          end
          block $B19
            block $B20
              local.get $l3
              i32.const 76
              i32.add
              local.get $l3
              i32.const 28
              i32.add
              call $f27
              i32.const 0
              i32.lt_s
              br_if $B20
              local.get $l3
              i32.const 76
              i32.add
              local.get $l3
              i32.const 76
              i32.add
              local.get $l3
              i32.const 28
              i32.add
              call $f31
              local.tee $l4
              br_if $B6
              local.get $l3
              i32.const 64
              i32.add
              local.get $l3
              i32.const 64
              i32.add
              local.get $l3
              i32.const 16
              i32.add
              call $f31
              local.tee $l4
              br_if $B6
              local.get $l3
              i32.const 52
              i32.add
              local.get $l3
              i32.const 52
              i32.add
              local.get $l3
              i32.const 4
              i32.add
              call $f31
              local.tee $l4
              i32.eqz
              br_if $B19
              br $B6
            end
            local.get $l3
            i32.const 28
            i32.add
            local.get $l3
            i32.const 28
            i32.add
            local.get $l3
            i32.const 76
            i32.add
            call $f31
            local.tee $l4
            br_if $B6
            local.get $l3
            i32.const 16
            i32.add
            local.get $l3
            i32.const 16
            i32.add
            local.get $l3
            i32.const 64
            i32.add
            call $f31
            local.tee $l4
            br_if $B6
            local.get $l3
            i32.const 4
            i32.add
            local.get $l3
            i32.const 4
            i32.add
            local.get $l3
            i32.const 52
            i32.add
            call $f31
            local.tee $l4
            br_if $B6
          end
          local.get $l3
          i32.const 76
          i32.add
          i32.const 0
          call $f28
          br_if $L11
        end
        loop $L21
          block $B22
            local.get $l3
            i32.const 16
            i32.add
            i32.const 0
            call $f28
            i32.const -1
            i32.le_s
            br_if $B22
            block $B23
              loop $L24
                local.get $l3
                i32.const 16
                i32.add
                local.get $p2
                call $f27
                i32.const 0
                i32.lt_s
                br_if $B23
                local.get $l3
                i32.const 16
                i32.add
                local.get $l3
                i32.const 16
                i32.add
                local.get $p2
                call $f31
                local.tee $l4
                i32.eqz
                br_if $L24
                br $B6
              end
              unreachable
            end
            local.get $p0
            local.get $l3
            i32.const 16
            i32.add
            call $f11
            local.set $l4
            br $B6
          end
          local.get $l3
          i32.const 16
          i32.add
          local.get $l3
          i32.const 16
          i32.add
          local.get $p2
          call $f18
          local.tee $l4
          i32.eqz
          br_if $L21
        end
      end
      block $B25
        local.get $l3
        i32.load offset=96
        local.tee $l6
        i32.eqz
        br_if $B25
        local.get $l6
        local.get $l3
        i32.load offset=92
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=96
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=96
      local.get $l3
      i64.const 1
      i64.store offset=88 align=4
      block $B26
        local.get $l3
        i32.load offset=84
        local.tee $l6
        i32.eqz
        br_if $B26
        local.get $l6
        local.get $l3
        i32.load offset=80
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=84
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=84
      local.get $l3
      i64.const 1
      i64.store offset=76 align=4
      block $B27
        local.get $l3
        i32.load offset=72
        local.tee $l6
        i32.eqz
        br_if $B27
        local.get $l6
        local.get $l3
        i32.load offset=68
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=72
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=72
      local.get $l3
      i64.const 1
      i64.store offset=64 align=4
      block $B28
        local.get $l3
        i32.load offset=60
        local.tee $l6
        i32.eqz
        br_if $B28
        local.get $l6
        local.get $l3
        i32.load offset=56
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=60
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=60
      local.get $l3
      i64.const 1
      i64.store offset=52 align=4
      block $B29
        local.get $l3
        i32.load offset=108
        local.tee $l6
        i32.eqz
        br_if $B29
        local.get $l6
        local.get $l3
        i32.load offset=104
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=108
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=108
      local.get $l3
      i64.const 1
      i64.store offset=100 align=4
      block $B30
        local.get $l3
        i32.load offset=48
        local.tee $l6
        i32.eqz
        br_if $B30
        local.get $l6
        local.get $l3
        i32.load offset=44
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=48
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=48
      local.get $l3
      i64.const 1
      i64.store offset=40 align=4
      block $B31
        local.get $l3
        i32.load offset=36
        local.tee $l6
        i32.eqz
        br_if $B31
        local.get $l6
        local.get $l3
        i32.load offset=32
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=36
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=36
      local.get $l3
      i64.const 1
      i64.store offset=28 align=4
      block $B32
        local.get $l3
        i32.load offset=24
        local.tee $l6
        i32.eqz
        br_if $B32
        local.get $l6
        local.get $l3
        i32.load offset=20
        i32.const 2
        i32.shl
        call $f4
        local.get $l3
        i32.load offset=24
        call $f64
      end
      local.get $l3
      i32.const 0
      i32.store offset=24
      local.get $l3
      i64.const 1
      i64.store offset=16 align=4
      local.get $l3
      i32.load offset=12
      local.tee $l6
      i32.eqz
      br_if $B0
      local.get $l6
      local.get $l3
      i32.load offset=8
      i32.const 2
      i32.shl
      call $f4
      local.get $l3
      i32.load offset=12
      call $f64
    end
    local.get $l3
    i32.const 112
    i32.add
    global.set $g0
    local.get $l4)
  (func $f41 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    i32.const 1
    i32.store offset=4
    local.get $l4
    local.get $p0
    i32.load offset=4
    local.tee $l5
    i32.store offset=8
    local.get $l4
    local.get $p0
    i32.load offset=8
    local.tee $l6
    i32.store offset=12
    i32.const -14
    local.set $l7
    block $B0
      local.get $l5
      i32.eqz
      br_if $B0
      local.get $l6
      i32.const -4
      i32.add
      local.set $l8
      local.get $l5
      local.set $p0
      block $B1
        loop $L2
          block $B3
            local.get $l8
            local.get $p0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if $B3
            local.get $l5
            local.set $p0
            block $B4
              block $B5
                loop $L6
                  local.get $l8
                  local.get $p0
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  br_if $B5
                  local.get $p0
                  i32.const -1
                  i32.add
                  local.tee $p0
                  br_if $L6
                  br $B4
                end
                unreachable
              end
              local.get $p0
              i32.const 1
              i32.gt_u
              br_if $B4
              local.get $l6
              i32.load
              i32.const 1
              i32.eq
              br_if $B0
            end
            block $B7
              loop $L8
                local.get $l8
                local.get $l5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                br_if $B7
                local.get $l5
                i32.const -1
                i32.add
                local.tee $l5
                br_if $L8
                br $B1
              end
              unreachable
            end
            local.get $l5
            i32.const 1
            i32.gt_u
            br_if $B1
            local.get $l6
            i32.load
            i32.const 2
            i32.ne
            br_if $B1
            i32.const 0
            local.set $l7
            br $B0
          end
          local.get $p0
          i32.const -1
          i32.add
          local.tee $p0
          br_if $L2
          br $B0
        end
        unreachable
      end
      i32.const 0
      local.set $l7
      block $B9
        block $B10
          local.get $l4
          i32.const 4
          i32.add
          call $f42
          local.tee $p0
          br_table $B9 $B0 $B10
        end
        local.get $p0
        local.set $l7
        br $B0
      end
      local.get $l4
      i32.const 4
      i32.add
      local.get $p1
      local.get $p2
      local.get $p3
      call $f43
      local.set $l7
    end
    local.get $l4
    i32.const 16
    i32.add
    global.set $g0
    local.get $l7)
  (func $f42 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    block $B0
      local.get $p0
      i32.load offset=8
      local.tee $l1
      i32.load8_u
      i32.const 1
      i32.and
      br_if $B0
      i32.const -14
      return
    end
    local.get $l1
    i32.const -4
    i32.add
    local.set $l2
    local.get $p0
    i32.load offset=4
    local.set $l3
    i32.const 0
    local.set $l4
    block $B1
      loop $L2
        i32.const 1
        local.set $l5
        local.get $l3
        i32.eqz
        br_if $B1
        local.get $l4
        i32.const 2
        i32.shl
        i32.const 65552
        i32.add
        i32.load
        local.tee $l6
        local.get $l6
        i32.const 31
        i32.shr_s
        local.tee $l7
        i32.xor
        local.get $l7
        i32.sub
        local.set $l8
        local.get $l3
        local.set $l7
        block $B3
          loop $L4
            local.get $l2
            local.get $l7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br_if $B3
            local.get $l7
            i32.const -1
            i32.add
            local.tee $l7
            br_if $L4
            br $B1
          end
          unreachable
        end
        local.get $p0
        i32.load
        local.set $l9
        block $B5
          local.get $l7
          i32.const 1
          i32.gt_u
          br_if $B5
          local.get $l9
          i32.const 0
          i32.lt_s
          br_if $B1
          local.get $l1
          i32.load
          local.tee $l7
          local.get $l8
          i32.gt_u
          br_if $B5
          local.get $l7
          local.get $l8
          i32.ge_u
          br_if $B1
          i32.const 0
          local.get $l9
          i32.sub
          local.set $l9
        end
        i32.const 1
        local.set $l5
        local.get $l9
        i32.const 1
        i32.lt_s
        br_if $B1
        i32.const 0
        local.set $l9
        local.get $l3
        local.set $l7
        i32.const -14
        local.set $l5
        block $B6
          block $B7
            local.get $l6
            i32.const -1
            i32.add
            br_table $B1 $B6 $B7
          end
          loop $L8
            local.get $l9
            i32.const 16
            i32.shl
            local.get $l2
            local.get $l7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee $l9
            i32.const 16
            i32.shr_u
            i32.or
            local.get $l6
            i32.rem_u
            i32.const 16
            i32.shl
            local.get $l9
            i32.const 65535
            i32.and
            i32.or
            local.get $l6
            i32.rem_u
            local.set $l9
            local.get $l7
            i32.const -1
            i32.add
            local.tee $l7
            br_if $L8
          end
          local.get $l6
          local.get $l9
          i32.sub
          local.get $l9
          local.get $l9
          select
          local.get $l9
          local.get $p0
          i32.load
          i32.const 0
          i32.lt_s
          select
          br_if $B6
          i32.const -14
          return
        end
        i32.const 0
        local.set $l5
        local.get $l4
        i32.const 1
        i32.add
        local.tee $l4
        i32.const 167
        i32.ne
        br_if $L2
      end
    end
    local.get $l5)
  (func $f43 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32)
    global.get $g0
    i32.const 80
    i32.sub
    local.tee $l4
    global.set $g0
    i32.const 0
    local.set $l5
    local.get $l4
    i32.const 0
    i32.store offset=60
    local.get $l4
    i64.const 1
    i64.store offset=52 align=4
    local.get $l4
    i32.const 0
    i32.store offset=48
    local.get $l4
    i64.const 1
    i64.store offset=40 align=4
    local.get $l4
    i32.const 0
    i32.store offset=36
    local.get $l4
    i64.const 1
    i64.store offset=28 align=4
    local.get $l4
    i32.const 0
    i32.store offset=24
    local.get $l4
    i64.const 1
    i64.store offset=16 align=4
    local.get $l4
    i32.const 0
    i32.store offset=12
    local.get $l4
    i64.const 1
    i64.store offset=4 align=4
    local.get $l4
    i64.const 4294967297
    i64.store offset=68 align=4
    local.get $l4
    i32.const 1
    i32.store offset=64
    local.get $l4
    local.get $l4
    i32.const 64
    i32.add
    i32.store offset=76
    block $B0
      local.get $l4
      i32.const 52
      i32.add
      local.get $p0
      local.get $l4
      i32.const 68
      i32.add
      call $f31
      local.tee $l6
      br_if $B0
      block $B1
        local.get $l4
        i32.load offset=56
        local.tee $l7
        i32.eqz
        br_if $B1
        i32.const 0
        local.set $l8
        local.get $l4
        i32.load offset=60
        local.set $l9
        i32.const 0
        local.set $l10
        block $B2
          block $B3
            loop $L4
              local.get $l8
              i32.const 32
              i32.add
              local.set $l11
              local.get $l9
              local.get $l10
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set $l12
              i32.const 0
              local.set $l13
              block $B5
                loop $L6
                  block $B7
                    local.get $l12
                    local.get $l13
                    i32.shr_u
                    local.tee $l6
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if $B7
                    local.get $l8
                    local.set $l5
                    br $B1
                  end
                  local.get $l6
                  i32.const 2
                  i32.and
                  br_if $B2
                  local.get $l6
                  i32.const 4
                  i32.and
                  br_if $B3
                  local.get $l6
                  i32.const 8
                  i32.and
                  br_if $B5
                  local.get $l8
                  i32.const 4
                  i32.add
                  local.set $l8
                  local.get $l13
                  i32.const 4
                  i32.add
                  local.tee $l13
                  i32.const 32
                  i32.ne
                  br_if $L6
                end
                i32.const 0
                local.set $l5
                local.get $l11
                local.set $l8
                local.get $l10
                i32.const 1
                i32.add
                local.tee $l10
                local.get $l7
                i32.ne
                br_if $L4
                br $B1
              end
            end
            local.get $l8
            i32.const 3
            i32.or
            local.set $l5
            br $B1
          end
          local.get $l8
          i32.const 2
          i32.or
          local.set $l5
          br $B1
        end
        local.get $l8
        i32.const 1
        i32.or
        local.set $l5
      end
      local.get $l4
      i32.const 40
      i32.add
      local.get $l4
      i32.const 52
      i32.add
      call $f11
      local.tee $l6
      br_if $B0
      local.get $l4
      i32.const 40
      i32.add
      local.get $l5
      call $f26
      local.tee $l6
      br_if $B0
      block $B8
        local.get $p1
        br_if $B8
        i32.const 0
        local.set $l6
        br $B0
      end
      i32.const 0
      local.set $l14
      loop $L9
        i32.const 0
        local.set $l7
        local.get $l4
        i32.const 16
        i32.add
        local.get $p0
        i32.load offset=4
        local.tee $l13
        i32.const 1073741823
        i32.and
        local.tee $l8
        call $f22
        local.tee $l6
        br_if $B0
        loop $L10
          block $B11
            local.get $l13
            i32.const 2
            i32.shl
            local.tee $l6
            i32.eqz
            br_if $B11
            block $B12
              local.get $l4
              i32.load offset=20
              local.tee $l12
              local.get $l8
              i32.ge_u
              br_if $B12
              i32.const -4
              local.set $l6
              br $B0
            end
            local.get $l4
            i32.load offset=24
            local.get $l6
            i32.add
            i32.const 0
            local.get $l12
            local.get $l13
            i32.sub
            i32.const 2
            i32.shl
            call $f58
            drop
            local.get $p3
            local.get $l4
            i32.load offset=24
            local.get $l6
            local.get $p2
            call_indirect $__indirect_function_table (type $t0)
            local.tee $l6
            br_if $B0
            local.get $l4
            i32.load offset=24
            local.tee $l13
            local.get $l13
            local.get $l8
            i32.const 2
            i32.shl
            i32.add
            i32.const -4
            i32.add
            local.tee $l8
            i32.gt_u
            br_if $B11
            loop $L13
              local.get $l13
              i32.load
              local.set $l6
              local.get $l13
              local.get $l8
              i32.load
              local.tee $l12
              i32.const 24
              i32.shl
              local.get $l12
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get $l12
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get $l12
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store
              local.get $l8
              local.get $l6
              i32.const 24
              i32.shl
              local.get $l6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get $l6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get $l6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store
              local.get $l13
              i32.const 4
              i32.add
              local.tee $l13
              local.get $l8
              i32.const -4
              i32.add
              local.tee $l8
              i32.le_u
              br_if $L13
            end
          end
          i32.const 0
          local.set $l10
          i32.const 0
          local.set $l11
          block $B14
            local.get $l4
            i32.load offset=20
            local.tee $l9
            i32.eqz
            br_if $B14
            local.get $l4
            i32.load offset=24
            local.set $l13
            local.get $l9
            local.set $l6
            block $B15
              loop $L16
                block $B17
                  local.get $l6
                  i32.const -1
                  i32.add
                  local.tee $l6
                  br_if $B17
                  local.get $l13
                  i32.load
                  local.set $l12
                  i32.const 32
                  local.set $l11
                  br $B15
                end
                local.get $l13
                local.get $l6
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee $l12
                i32.eqz
                br_if $L16
              end
              local.get $l6
              i32.const 5
              i32.shl
              i32.const 32
              i32.add
              local.set $l11
            end
            i32.const 0
            local.set $l6
            i32.const -2147483648
            local.set $l13
            block $B18
              local.get $l12
              i32.const 0
              i32.lt_s
              br_if $B18
              block $B19
                loop $L20
                  local.get $l6
                  local.tee $l8
                  i32.const 30
                  i32.gt_u
                  br_if $B19
                  local.get $l8
                  i32.const 1
                  i32.add
                  local.set $l6
                  local.get $l13
                  i32.const 1
                  i32.shr_u
                  local.tee $l13
                  local.get $l12
                  i32.and
                  i32.eqz
                  br_if $L20
                end
              end
              local.get $l8
              i32.const -1
              i32.xor
              local.set $l6
            end
            local.get $l6
            local.get $l11
            i32.add
            local.set $l11
          end
          block $B21
            local.get $l4
            i32.load offset=56
            local.tee $l13
            i32.eqz
            br_if $B21
            local.get $l4
            i32.load offset=60
            local.set $l8
            local.get $l13
            local.set $l6
            block $B22
              loop $L23
                block $B24
                  local.get $l6
                  i32.const -1
                  i32.add
                  local.tee $l6
                  br_if $B24
                  local.get $l8
                  i32.load
                  local.set $l10
                  i32.const 32
                  local.set $l15
                  br $B22
                end
                local.get $l8
                local.get $l6
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee $l10
                i32.eqz
                br_if $L23
              end
              local.get $l6
              i32.const 5
              i32.shl
              i32.const 32
              i32.add
              local.set $l15
            end
            i32.const 0
            local.set $l6
            i32.const -2147483648
            local.set $l8
            block $B25
              local.get $l10
              i32.const 0
              i32.lt_s
              br_if $B25
              block $B26
                loop $L27
                  local.get $l6
                  local.tee $l12
                  i32.const 30
                  i32.gt_u
                  br_if $B26
                  local.get $l12
                  i32.const 1
                  i32.add
                  local.set $l6
                  local.get $l8
                  i32.const 1
                  i32.shr_u
                  local.tee $l8
                  local.get $l10
                  i32.and
                  i32.eqz
                  br_if $L27
                end
              end
              local.get $l12
              i32.const -1
              i32.xor
              local.set $l6
            end
            local.get $l6
            local.get $l15
            i32.add
            local.set $l10
          end
          block $B28
            local.get $l11
            local.get $l10
            i32.le_u
            br_if $B28
            local.get $l4
            i32.load offset=24
            local.get $l9
            i32.const -1
            i32.add
            local.tee $l6
            i32.const 2
            i32.shl
            i32.add
            local.tee $l8
            local.get $l8
            i32.load
            i32.const -1
            local.get $l10
            local.get $l6
            i32.const 5
            i32.shl
            i32.const -1
            i32.xor
            i32.add
            i32.shl
            i32.const -1
            i32.xor
            i32.and
            i32.store
          end
          block $B29
            local.get $l7
            i32.const 31
            i32.ne
            br_if $B29
            i32.const -14
            local.set $l6
            br $B0
          end
          i32.const 0
          local.set $l12
          i32.const 0
          local.set $l6
          block $B30
            local.get $l9
            i32.eqz
            br_if $B30
            local.get $l4
            i32.load offset=24
            i32.const -4
            i32.add
            local.set $l8
            local.get $l9
            local.set $l6
            loop $L31
              local.get $l8
              local.get $l6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br_if $B30
              local.get $l6
              i32.const -1
              i32.add
              local.tee $l6
              br_if $L31
            end
            i32.const 0
            local.set $l6
          end
          block $B32
            local.get $l13
            i32.eqz
            br_if $B32
            local.get $l4
            i32.load offset=60
            i32.const -4
            i32.add
            local.set $l8
            loop $L33
              block $B34
                local.get $l8
                local.get $l13
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if $B34
                local.get $l13
                local.set $l12
                br $B32
              end
              local.get $l13
              i32.const -1
              i32.add
              local.tee $l13
              br_if $L33
            end
          end
          block $B35
            block $B36
              local.get $l12
              local.get $l6
              i32.or
              i32.eqz
              br_if $B36
              block $B37
                block $B38
                  block $B39
                    local.get $l6
                    local.get $l12
                    i32.le_u
                    br_if $B39
                    local.get $l4
                    i32.load offset=16
                    local.set $l12
                    br $B38
                  end
                  block $B40
                    local.get $l12
                    local.get $l6
                    i32.le_u
                    br_if $B40
                    i32.const 0
                    local.get $l4
                    i32.load offset=52
                    i32.sub
                    local.set $l12
                    br $B38
                  end
                  local.get $l4
                  i32.load offset=52
                  local.set $l13
                  block $B41
                    block $B42
                      local.get $l4
                      i32.load offset=16
                      local.tee $l12
                      i32.const 1
                      i32.lt_s
                      br_if $B42
                      local.get $l13
                      i32.const 0
                      i32.ge_s
                      br_if $B41
                      br $B36
                    end
                    local.get $l12
                    i32.eqz
                    br_if $B41
                    local.get $l13
                    i32.const 0
                    i32.gt_s
                    br_if $B37
                  end
                  local.get $l4
                  i32.load offset=60
                  local.set $l10
                  local.get $l4
                  i32.load offset=24
                  local.set $l11
                  loop $L43
                    local.get $l6
                    i32.eqz
                    br_if $B36
                    local.get $l11
                    local.get $l6
                    i32.const -1
                    i32.add
                    local.tee $l6
                    i32.const 2
                    i32.shl
                    local.tee $l13
                    i32.add
                    i32.load
                    local.tee $l8
                    local.get $l10
                    local.get $l13
                    i32.add
                    i32.load
                    local.tee $l13
                    i32.gt_u
                    br_if $B38
                    local.get $l8
                    local.get $l13
                    i32.ge_u
                    br_if $L43
                  end
                  i32.const 0
                  local.get $l12
                  i32.sub
                  local.set $l12
                end
                local.get $l12
                i32.const -1
                i32.gt_s
                br_if $B36
              end
              local.get $l9
              i32.eqz
              br_if $B36
              local.get $l4
              i32.load offset=24
              local.tee $l13
              i32.const -4
              i32.add
              local.set $l6
              block $B44
                loop $L45
                  local.get $l6
                  local.get $l9
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  br_if $B44
                  local.get $l9
                  i32.const -1
                  i32.add
                  local.tee $l9
                  br_if $L45
                  br $B36
                end
                unreachable
              end
              local.get $l4
              i32.load offset=16
              local.set $l6
              block $B46
                local.get $l9
                i32.const 1
                i32.gt_u
                br_if $B46
                local.get $l6
                i32.const 0
                i32.lt_s
                br_if $B36
                local.get $l13
                i32.load
                i32.const 2
                i32.lt_u
                br_if $B36
                local.get $l6
                i32.eqz
                br_if $B36
                br $B35
              end
              local.get $l6
              i32.const 0
              i32.gt_s
              br_if $B35
            end
            local.get $l7
            i32.const 1
            i32.add
            local.set $l7
            local.get $l4
            i32.const 16
            i32.add
            local.get $p0
            i32.load offset=4
            local.tee $l13
            i32.const 1073741823
            i32.and
            local.tee $l8
            call $f22
            local.tee $l6
            i32.eqz
            br_if $L10
            br $B0
          end
        end
        local.get $l4
        i32.const 16
        i32.add
        local.get $l4
        i32.const 16
        i32.add
        local.get $l4
        i32.const 40
        i32.add
        local.get $p0
        local.get $l4
        i32.const 4
        i32.add
        call $f35
        local.tee $l6
        br_if $B0
        block $B47
          local.get $l4
          i32.const 16
          i32.add
          local.get $l4
          i32.const 52
          i32.add
          call $f27
          i32.eqz
          br_if $B47
          local.get $l4
          i32.const 16
          i32.add
          i32.const 1
          call $f28
          i32.eqz
          br_if $B47
          i32.const 1
          local.set $l10
          block $B48
            local.get $l5
            i32.const 2
            i32.lt_u
            br_if $B48
            loop $L49
              i32.const 0
              local.set $l12
              i32.const 0
              local.set $l8
              block $B50
                local.get $l4
                i32.load offset=20
                local.tee $l6
                i32.eqz
                br_if $B50
                local.get $l4
                i32.load offset=24
                i32.const -4
                i32.add
                local.set $l13
                loop $L51
                  block $B52
                    local.get $l13
                    local.get $l6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.eqz
                    br_if $B52
                    local.get $l6
                    local.set $l8
                    br $B50
                  end
                  local.get $l6
                  i32.const -1
                  i32.add
                  local.tee $l6
                  br_if $L51
                end
                i32.const 0
                local.set $l8
              end
              block $B53
                local.get $l4
                i32.load offset=56
                local.tee $l6
                i32.eqz
                br_if $B53
                local.get $l4
                i32.load offset=60
                i32.const -4
                i32.add
                local.set $l13
                loop $L54
                  block $B55
                    local.get $l13
                    local.get $l6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.eqz
                    br_if $B55
                    local.get $l6
                    local.set $l12
                    br $B53
                  end
                  local.get $l6
                  i32.const -1
                  i32.add
                  local.tee $l6
                  br_if $L54
                end
              end
              local.get $l12
              local.get $l8
              i32.or
              i32.eqz
              br_if $B48
              block $B56
                block $B57
                  block $B58
                    local.get $l8
                    local.get $l12
                    i32.le_u
                    br_if $B58
                    local.get $l4
                    i32.load offset=16
                    local.set $l12
                    br $B57
                  end
                  block $B59
                    local.get $l12
                    local.get $l8
                    i32.le_u
                    br_if $B59
                    i32.const 0
                    local.get $l4
                    i32.load offset=52
                    i32.sub
                    local.set $l12
                    br $B57
                  end
                  local.get $l4
                  i32.load offset=52
                  local.set $l6
                  block $B60
                    block $B61
                      local.get $l4
                      i32.load offset=16
                      local.tee $l12
                      i32.const 1
                      i32.lt_s
                      br_if $B61
                      local.get $l6
                      i32.const 0
                      i32.ge_s
                      br_if $B60
                      br $B56
                    end
                    local.get $l12
                    i32.eqz
                    br_if $B60
                    local.get $l6
                    i32.const 0
                    i32.gt_s
                    br_if $B56
                  end
                  local.get $l4
                  i32.load offset=60
                  local.set $l9
                  local.get $l4
                  i32.load offset=24
                  local.set $l7
                  loop $L62
                    local.get $l8
                    i32.eqz
                    br_if $B48
                    local.get $l7
                    local.get $l8
                    i32.const -1
                    i32.add
                    local.tee $l8
                    i32.const 2
                    i32.shl
                    local.tee $l6
                    i32.add
                    i32.load
                    local.tee $l13
                    local.get $l9
                    local.get $l6
                    i32.add
                    i32.load
                    local.tee $l6
                    i32.gt_u
                    br_if $B57
                    local.get $l13
                    local.get $l6
                    i32.ge_u
                    br_if $L62
                  end
                  i32.const 0
                  local.get $l12
                  i32.sub
                  local.set $l12
                end
                local.get $l12
                i32.eqz
                br_if $B48
              end
              local.get $l4
              i32.const 28
              i32.add
              local.get $l4
              i32.const 16
              i32.add
              local.get $l4
              i32.const 16
              i32.add
              call $f33
              local.tee $l6
              br_if $B0
              local.get $l4
              i32.const 16
              i32.add
              local.get $l4
              i32.const 28
              i32.add
              local.get $p0
              call $f34
              local.tee $l6
              br_if $B0
              local.get $l4
              i32.const 16
              i32.add
              i32.const 1
              call $f28
              i32.eqz
              br_if $B48
              local.get $l10
              i32.const 1
              i32.add
              local.tee $l10
              local.get $l5
              i32.lt_u
              br_if $L49
            end
          end
          block $B63
            local.get $l4
            i32.const 16
            i32.add
            local.get $l4
            i32.const 52
            i32.add
            call $f27
            i32.eqz
            br_if $B63
            i32.const -14
            local.set $l6
            br $B0
          end
          i32.const -14
          local.set $l6
          local.get $l4
          i32.const 16
          i32.add
          i32.const 1
          call $f28
          i32.eqz
          br_if $B0
        end
        i32.const 0
        local.set $l6
        local.get $l14
        i32.const 1
        i32.add
        local.tee $l14
        local.get $p1
        i32.ne
        br_if $L9
      end
    end
    block $B64
      local.get $l4
      i32.load offset=60
      local.tee $l13
      i32.eqz
      br_if $B64
      local.get $l13
      local.get $l4
      i32.load offset=56
      i32.const 2
      i32.shl
      call $f4
      local.get $l4
      i32.load offset=60
      call $f64
    end
    local.get $l4
    i32.const 0
    i32.store offset=60
    local.get $l4
    i64.const 1
    i64.store offset=52 align=4
    block $B65
      local.get $l4
      i32.load offset=48
      local.tee $l13
      i32.eqz
      br_if $B65
      local.get $l13
      local.get $l4
      i32.load offset=44
      i32.const 2
      i32.shl
      call $f4
      local.get $l4
      i32.load offset=48
      call $f64
    end
    local.get $l4
    i32.const 0
    i32.store offset=48
    local.get $l4
    i64.const 1
    i64.store offset=40 align=4
    block $B66
      local.get $l4
      i32.load offset=36
      local.tee $l13
      i32.eqz
      br_if $B66
      local.get $l13
      local.get $l4
      i32.load offset=32
      i32.const 2
      i32.shl
      call $f4
      local.get $l4
      i32.load offset=36
      call $f64
    end
    local.get $l4
    i32.const 0
    i32.store offset=36
    local.get $l4
    i64.const 1
    i64.store offset=28 align=4
    block $B67
      local.get $l4
      i32.load offset=24
      local.tee $l13
      i32.eqz
      br_if $B67
      local.get $l13
      local.get $l4
      i32.load offset=20
      i32.const 2
      i32.shl
      call $f4
      local.get $l4
      i32.load offset=24
      call $f64
    end
    local.get $l4
    i32.const 0
    i32.store offset=24
    local.get $l4
    i64.const 1
    i64.store offset=16 align=4
    block $B68
      local.get $l4
      i32.load offset=12
      local.tee $l13
      i32.eqz
      br_if $B68
      local.get $l13
      local.get $l4
      i32.load offset=8
      i32.const 2
      i32.shl
      call $f4
      local.get $l4
      i32.load offset=12
      call $f64
    end
    local.get $l4
    i32.const 80
    i32.add
    global.set $g0
    local.get $l6)
  (func $f44 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l5
    global.set $g0
    i32.const -4
    local.set $l6
    block $B0
      local.get $p1
      i32.const -8193
      i32.add
      i32.const -8190
      i32.lt_u
      br_if $B0
      local.get $l5
      i64.const 1
      i64.store offset=4 align=4
      local.get $l5
      i32.const 0
      i32.store offset=12
      local.get $p1
      i32.const 5
      i32.shr_u
      local.get $p1
      i32.const 31
      i32.and
      i32.const 0
      i32.ne
      i32.add
      local.set $l7
      i32.const 2
      local.set $l8
      block $B1
        block $B2
          local.get $p2
          i32.const 2
          i32.and
          br_if $B2
          local.get $p1
          i32.const 1299
          i32.gt_u
          br_if $B1
          block $B3
            local.get $p1
            i32.const 849
            i32.le_u
            br_if $B3
            i32.const 3
            local.set $l8
            br $B1
          end
          block $B4
            local.get $p1
            i32.const 649
            i32.le_u
            br_if $B4
            i32.const 4
            local.set $l8
            br $B1
          end
          block $B5
            local.get $p1
            i32.const 349
            i32.le_u
            br_if $B5
            i32.const 8
            local.set $l8
            br $B1
          end
          block $B6
            local.get $p1
            i32.const 249
            i32.le_u
            br_if $B6
            i32.const 12
            local.set $l8
            br $B1
          end
          i32.const 18
          i32.const 27
          local.get $p1
          i32.const 149
          i32.gt_u
          select
          local.set $l8
          br $B1
        end
        block $B7
          local.get $p1
          i32.const 1449
          i32.le_u
          br_if $B7
          i32.const 4
          local.set $l8
          br $B1
        end
        block $B8
          local.get $p1
          i32.const 1149
          i32.le_u
          br_if $B8
          i32.const 5
          local.set $l8
          br $B1
        end
        block $B9
          local.get $p1
          i32.const 999
          i32.le_u
          br_if $B9
          i32.const 6
          local.set $l8
          br $B1
        end
        block $B10
          local.get $p1
          i32.const 849
          i32.le_u
          br_if $B10
          i32.const 7
          local.set $l8
          br $B1
        end
        block $B11
          local.get $p1
          i32.const 749
          i32.le_u
          br_if $B11
          i32.const 8
          local.set $l8
          br $B1
        end
        block $B12
          local.get $p1
          i32.const 499
          i32.le_u
          br_if $B12
          i32.const 13
          local.set $l8
          br $B1
        end
        block $B13
          local.get $p1
          i32.const 249
          i32.le_u
          br_if $B13
          i32.const 28
          local.set $l8
          br $B1
        end
        i32.const 40
        i32.const 51
        local.get $p1
        i32.const 149
        i32.gt_u
        select
        local.set $l8
      end
      block $B14
        local.get $p0
        local.get $l7
        call $f22
        local.tee $l6
        br_if $B14
        local.get $l7
        i32.const 2
        i32.shl
        local.set $l9
        local.get $p2
        i32.const 1
        i32.and
        local.set $l10
        local.get $l7
        i32.const 5
        i32.shl
        local.tee $l11
        local.get $p1
        i32.sub
        local.set $l12
        loop $L15
          block $B16
            block $B17
              local.get $l7
              br_if $B17
              local.get $p0
              i32.load offset=8
              local.set $l13
              br $B16
            end
            block $B18
              local.get $p0
              i32.load offset=4
              local.tee $l6
              local.get $l7
              i32.ge_u
              br_if $B18
              i32.const -4
              local.set $l6
              br $B14
            end
            local.get $p0
            i32.load offset=8
            local.get $l9
            i32.add
            i32.const 0
            local.get $l6
            local.get $l7
            i32.sub
            i32.const 2
            i32.shl
            call $f58
            drop
            local.get $p4
            local.get $p0
            i32.load offset=8
            local.get $l9
            local.get $p3
            call_indirect $__indirect_function_table (type $t0)
            local.tee $l6
            br_if $B14
            local.get $p0
            i32.load offset=8
            local.tee $l13
            local.set $p2
            local.get $l13
            local.get $l13
            local.get $l9
            i32.add
            i32.const -4
            i32.add
            local.tee $l14
            i32.gt_u
            br_if $B16
            loop $L19
              local.get $p2
              i32.load
              local.set $l6
              local.get $p2
              local.get $l14
              i32.load
              local.tee $l15
              i32.const 24
              i32.shl
              local.get $l15
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get $l15
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get $l15
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store
              local.get $l14
              local.get $l6
              i32.const 24
              i32.shl
              local.get $l6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get $l6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get $l6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store
              local.get $p2
              i32.const 4
              i32.add
              local.tee $p2
              local.get $l14
              i32.const -4
              i32.add
              local.tee $l14
              i32.le_u
              br_if $L19
            end
          end
          block $B20
            local.get $l13
            local.get $l9
            i32.add
            i32.const -4
            i32.add
            i32.load
            i32.const -1257966797
            i32.le_u
            br_if $B20
            block $B21
              local.get $l11
              local.get $p1
              i32.le_u
              br_if $B21
              local.get $p0
              local.get $l12
              call $f26
              local.tee $l6
              br_if $B14
              local.get $p0
              i32.load offset=8
              local.set $l13
            end
            local.get $l13
            local.get $l13
            i32.load
            local.tee $l6
            i32.const 1
            i32.or
            i32.store
            block $B22
              local.get $l10
              br_if $B22
              local.get $p0
              local.get $l8
              local.get $p3
              local.get $p4
              call $f41
              local.tee $l6
              i32.const -14
              i32.eq
              br_if $B20
              br $B14
            end
            local.get $l13
            local.get $l6
            i32.const 3
            i32.or
            i32.store
            i32.const 0
            local.set $p2
            block $B23
              local.get $p0
              i32.load offset=4
              local.tee $l6
              i32.eqz
              br_if $B23
              local.get $l13
              i32.const -4
              i32.add
              local.set $l14
              i32.const 0
              local.set $p2
              loop $L24
                local.get $p2
                i32.const 16
                i32.shl
                local.get $l14
                local.get $l6
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee $p2
                i32.const 16
                i32.shr_u
                i32.or
                i32.const 3
                i32.rem_u
                i32.const 16
                i32.shl
                local.get $p2
                i32.const 65535
                i32.and
                i32.or
                i32.const 3
                i32.rem_u
                local.set $p2
                local.get $l6
                i32.const -1
                i32.add
                local.tee $l6
                br_if $L24
              end
            end
            block $B25
              block $B26
                block $B27
                  local.get $p2
                  i32.const 3
                  i32.xor
                  local.get $p2
                  local.get $p0
                  i32.load
                  i32.const 0
                  i32.lt_s
                  select
                  local.get $p2
                  local.get $p2
                  select
                  br_table $B27 $B26 $B25
                end
                local.get $l5
                i64.const 4294967297
                i64.store offset=20 align=4
                local.get $l5
                i32.const 8
                i32.store offset=16
                local.get $l5
                local.get $l5
                i32.const 16
                i32.add
                i32.store offset=28
                local.get $p0
                local.get $p0
                local.get $l5
                i32.const 20
                i32.add
                call $f18
                local.tee $l6
                i32.eqz
                br_if $B25
                br $B14
              end
              local.get $l5
              i64.const 4294967297
              i64.store offset=20 align=4
              local.get $l5
              i32.const 4
              i32.store offset=16
              local.get $l5
              local.get $l5
              i32.const 16
              i32.add
              i32.store offset=28
              local.get $p0
              local.get $p0
              local.get $l5
              i32.const 20
              i32.add
              call $f18
              local.tee $l6
              br_if $B14
            end
            local.get $l5
            i32.const 4
            i32.add
            local.get $p0
            call $f11
            local.tee $l6
            br_if $B14
            local.get $l5
            i32.const 4
            i32.add
            i32.const 1
            call $f26
            local.tee $l6
            br_if $B14
            loop $L28
              block $B29
                block $B30
                  local.get $p0
                  call $f42
                  local.tee $l6
                  br_if $B30
                  local.get $l5
                  i32.const 4
                  i32.add
                  call $f42
                  local.tee $l6
                  br_if $B30
                  local.get $p0
                  local.get $l8
                  local.get $p3
                  local.get $p4
                  call $f43
                  local.tee $l6
                  br_if $B30
                  local.get $l5
                  i32.const 4
                  i32.add
                  local.get $l8
                  local.get $p3
                  local.get $p4
                  call $f43
                  local.tee $l6
                  i32.const -14
                  i32.eq
                  br_if $B29
                  br $B14
                end
                local.get $l6
                i32.const -14
                i32.ne
                br_if $B14
              end
              local.get $l5
              i64.const 4294967297
              i64.store offset=20 align=4
              local.get $l5
              i32.const 12
              i32.store offset=16
              local.get $l5
              local.get $l5
              i32.const 16
              i32.add
              i32.store offset=28
              local.get $p0
              local.get $p0
              local.get $l5
              i32.const 20
              i32.add
              call $f18
              local.tee $l6
              br_if $B14
              local.get $l5
              i64.const 4294967297
              i64.store offset=20 align=4
              local.get $l5
              i32.const 6
              i32.store offset=16
              local.get $l5
              local.get $l5
              i32.const 16
              i32.add
              i32.store offset=28
              local.get $l5
              i32.const 4
              i32.add
              local.get $l5
              i32.const 4
              i32.add
              local.get $l5
              i32.const 20
              i32.add
              call $f18
              local.tee $l6
              i32.eqz
              br_if $L28
              br $B14
            end
            unreachable
          end
          local.get $p0
          local.get $l7
          call $f22
          local.tee $l6
          i32.eqz
          br_if $L15
        end
      end
      local.get $l5
      i32.load offset=12
      local.tee $p2
      i32.eqz
      br_if $B0
      local.get $p2
      local.get $l5
      i32.load offset=8
      i32.const 2
      i32.shl
      call $f4
      local.get $l5
      i32.load offset=12
      call $f64
    end
    local.get $l5
    i32.const 32
    i32.add
    global.set $g0
    local.get $l6)
  (func $f45 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32)
    i32.const -16512
    local.set $l2
    block $B0
      local.get $p0
      i32.load offset=4
      local.get $p0
      i32.const 8
      i32.add
      local.tee $l3
      call $f16
      i32.ne
      br_if $B0
      local.get $p0
      i32.load offset=4
      i32.const 1024
      i32.gt_u
      br_if $B0
      local.get $l3
      i32.const 0
      call $f28
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l3
      i32.const 0
      call $f14
      i32.eqz
      br_if $B0
      block $B1
        block $B2
          local.get $p1
          i32.eqz
          br_if $B2
          local.get $p0
          i32.const 44
          i32.add
          local.tee $l3
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          local.get $l3
          i32.const 0
          call $f14
          i32.eqz
          br_if $B0
          local.get $p0
          i32.const 56
          i32.add
          local.tee $l3
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          local.get $l3
          i32.const 0
          call $f14
          i32.eqz
          br_if $B0
          local.get $p0
          i32.const 20
          i32.add
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          local.get $p0
          i32.const 68
          i32.add
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          local.get $p0
          i32.const 80
          i32.add
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          local.get $p0
          i32.const 92
          i32.add
          i32.const 0
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B0
          br $B1
        end
        local.get $p0
        i32.const 20
        i32.add
        i32.const 0
        call $f28
        i32.const 1
        i32.lt_s
        br_if $B0
      end
      i32.const 0
      local.set $l2
    end
    local.get $l2)
  (func $f46 (type $t4) (param $p0 i32)
    local.get $p0
    i32.const 0
    i32.const 172
    call $f58
    drop)
  (func $f47 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32)
    global.get $g0
    i32.const 48
    i32.sub
    local.tee $l5
    global.set $g0
    local.get $l5
    i32.const 36
    i32.add
    call $f8
    local.get $l5
    i32.const 24
    i32.add
    call $f8
    local.get $l5
    i32.const 12
    i32.add
    call $f8
    i32.const -16512
    local.set $l6
    block $B0
      local.get $p3
      i32.const 1
      i32.and
      br_if $B0
      local.get $p3
      i32.const 128
      i32.lt_u
      br_if $B0
      local.get $p4
      i32.const 3
      i32.lt_s
      br_if $B0
      local.get $p0
      i32.const 20
      i32.add
      local.tee $l7
      local.get $p4
      call $f13
      local.tee $l6
      br_if $B0
      local.get $p0
      i32.const 44
      i32.add
      local.tee $p4
      local.get $p3
      i32.const 1
      i32.shr_u
      local.tee $l8
      local.get $p3
      i32.const 1024
      i32.gt_u
      i32.const 1
      i32.shl
      local.tee $l9
      local.get $p1
      local.get $p2
      call $f44
      local.tee $l6
      br_if $B0
      local.get $l8
      i32.const -99
      i32.add
      i32.const 0
      local.get $p3
      i32.const 199
      i32.gt_u
      select
      local.set $l10
      local.get $p0
      i32.const 32
      i32.add
      local.set $l11
      local.get $p0
      i32.const 56
      i32.add
      local.set $p3
      loop $L1
        local.get $p3
        local.get $l8
        local.get $l9
        local.get $p1
        local.get $p2
        call $f44
        local.tee $l6
        br_if $B0
        local.get $l5
        i32.const 36
        i32.add
        local.get $p4
        local.get $p3
        call $f31
        local.tee $l6
        br_if $B0
        block $B2
          block $B3
            local.get $l5
            i32.const 36
            i32.add
            call $f15
            local.get $l10
            i32.le_u
            br_if $B3
            block $B4
              local.get $l5
              i32.load offset=36
              i32.const -1
              i32.gt_s
              br_if $B4
              local.get $p4
              local.get $p3
              call $f12
            end
            local.get $p4
            local.get $p4
            i32.const 1
            call $f32
            local.tee $l6
            br_if $B0
            local.get $p3
            local.get $p3
            i32.const 1
            call $f32
            local.tee $l6
            br_if $B0
            local.get $l5
            i32.const 36
            i32.add
            local.get $p4
            local.get $p3
            call $f33
            local.tee $l6
            br_if $B0
            local.get $l5
            i32.const 24
            i32.add
            local.get $l7
            local.get $l5
            i32.const 36
            i32.add
            call $f38
            local.tee $l6
            br_if $B0
            local.get $l5
            i32.const 24
            i32.add
            i32.const 1
            call $f28
            br_if $B3
            local.get $l5
            i32.const 24
            i32.add
            local.get $p4
            local.get $p3
            call $f38
            local.tee $l6
            br_if $B0
            local.get $l5
            i32.const 12
            i32.add
            i32.const 0
            local.get $l5
            i32.const 36
            i32.add
            local.get $l5
            i32.const 24
            i32.add
            call $f21
            local.tee $l6
            br_if $B0
            local.get $l11
            local.get $l7
            local.get $l5
            i32.const 12
            i32.add
            call $f40
            local.tee $l6
            br_if $B0
            local.get $l11
            call $f15
            local.get $l8
            i32.gt_u
            br_if $B2
          end
          local.get $p4
          local.get $l8
          local.get $l9
          local.get $p1
          local.get $p2
          call $f44
          local.tee $l6
          i32.eqz
          br_if $L1
          br $B0
        end
      end
      local.get $p4
      local.get $p4
      i32.const 1
      call $f20
      local.tee $l6
      br_if $B0
      local.get $p3
      local.get $p3
      i32.const 1
      call $f20
      local.tee $l6
      br_if $B0
      local.get $p0
      i32.const 8
      i32.add
      local.tee $p2
      local.get $p4
      local.get $p3
      call $f33
      local.tee $l6
      br_if $B0
      local.get $p0
      local.get $p2
      call $f16
      i32.store offset=4
      local.get $p4
      local.get $p3
      local.get $l11
      local.get $p0
      i32.const 68
      i32.add
      local.get $p0
      i32.const 80
      i32.add
      local.get $p0
      i32.const 92
      i32.add
      call $f54
      local.tee $l6
      br_if $B0
      local.get $p0
      call $f48
      local.set $l6
    end
    local.get $l5
    i32.const 36
    i32.add
    call $f9
    local.get $l5
    i32.const 24
    i32.add
    call $f9
    local.get $l5
    i32.const 12
    i32.add
    call $f9
    block $B5
      block $B6
        local.get $l6
        br_if $B6
        i32.const 0
        local.set $l6
        br $B5
      end
      local.get $p0
      call $f49
      local.get $l6
      i32.const -16768
      i32.add
      local.get $l6
      local.get $l6
      i32.const 127
      i32.add
      i32.const 128
      i32.lt_u
      select
      local.set $l6
    end
    local.get $l5
    i32.const 48
    i32.add
    global.set $g0
    local.get $l6)
  (func $f48 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32)
    i32.const -16896
    local.set $l1
    block $B0
      local.get $p0
      call $f50
      br_if $B0
      local.get $p0
      i32.const 1
      call $f45
      br_if $B0
      local.get $p0
      i32.const 8
      i32.add
      local.get $p0
      i32.const 44
      i32.add
      local.tee $l2
      local.get $p0
      i32.const 56
      i32.add
      local.tee $l3
      local.get $p0
      i32.const 32
      i32.add
      local.tee $l4
      local.get $p0
      i32.const 20
      i32.add
      i32.const 0
      i32.const 0
      call $f55
      br_if $B0
      i32.const -16896
      i32.const 0
      local.get $l2
      local.get $l3
      local.get $l4
      local.get $p0
      i32.const 68
      i32.add
      local.get $p0
      i32.const 80
      i32.add
      local.get $p0
      i32.const 92
      i32.add
      call $f56
      select
      local.set $l1
    end
    local.get $l1)
  (func $f49 (type $t4) (param $p0 i32)
    block $B0
      local.get $p0
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 140
      i32.add
      call $f9
      local.get $p0
      i32.const 152
      i32.add
      call $f9
      local.get $p0
      i32.const 104
      i32.add
      call $f9
      local.get $p0
      i32.const 32
      i32.add
      call $f9
      local.get $p0
      i32.const 56
      i32.add
      call $f9
      local.get $p0
      i32.const 44
      i32.add
      call $f9
      local.get $p0
      i32.const 20
      i32.add
      call $f9
      local.get $p0
      i32.const 8
      i32.add
      call $f9
      local.get $p0
      i32.const 128
      i32.add
      call $f9
      local.get $p0
      i32.const 116
      i32.add
      call $f9
      local.get $p0
      i32.const 92
      i32.add
      call $f9
      local.get $p0
      i32.const 80
      i32.add
      call $f9
      local.get $p0
      i32.const 68
      i32.add
      call $f9
    end)
  (func $f50 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    i32.const -16896
    local.set $l1
    block $B0
      local.get $p0
      i32.load offset=4
      local.get $p0
      i32.const 8
      i32.add
      local.tee $l2
      call $f16
      i32.ne
      br_if $B0
      local.get $p0
      i32.load offset=4
      i32.const 1024
      i32.gt_u
      br_if $B0
      local.get $l2
      i32.const 0
      call $f28
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l2
      i32.const 0
      call $f14
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 20
      i32.add
      local.tee $p0
      i32.const 0
      call $f28
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l2
      call $f15
      i32.const 128
      i32.lt_u
      br_if $B0
      local.get $p0
      i32.const 0
      call $f14
      i32.eqz
      br_if $B0
      local.get $p0
      call $f15
      i32.const 2
      i32.lt_u
      br_if $B0
      i32.const 0
      i32.const -16896
      local.get $p0
      local.get $l2
      call $f27
      i32.const 0
      i32.lt_s
      select
      local.set $l1
    end
    local.get $l1)
  (func $f51 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    i32.const -16512
    local.set $l4
    block $B0
      local.get $p0
      i32.load offset=4
      local.get $p0
      i32.const 8
      i32.add
      local.tee $l5
      call $f16
      i32.ne
      br_if $B0
      local.get $p0
      i32.load offset=4
      i32.const 1024
      i32.gt_u
      br_if $B0
      local.get $l5
      i32.const 0
      call $f28
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l5
      i32.const 0
      call $f14
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 20
      i32.add
      local.tee $l6
      i32.const 0
      call $f28
      i32.const 1
      i32.lt_s
      br_if $B0
      local.get $l3
      i32.const 4
      i32.add
      call $f8
      block $B1
        block $B2
          block $B3
            local.get $l3
            i32.const 4
            i32.add
            local.get $p1
            local.get $p0
            i32.load offset=4
            call $f23
            local.tee $l4
            br_if $B3
            i32.const -4
            local.set $l4
            local.get $l3
            i32.const 4
            i32.add
            local.get $l5
            call $f27
            i32.const -1
            i32.gt_s
            br_if $B3
            local.get $p0
            i32.load offset=4
            local.set $p1
            local.get $l3
            i32.const 4
            i32.add
            local.get $l3
            i32.const 4
            i32.add
            local.get $l6
            local.get $l5
            local.get $p0
            i32.const 104
            i32.add
            call $f35
            local.tee $l4
            i32.eqz
            br_if $B2
          end
          local.get $l3
          i32.const 4
          i32.add
          call $f9
          br $B1
        end
        local.get $l3
        i32.const 4
        i32.add
        local.get $p2
        local.get $p1
        call $f24
        local.set $l4
        local.get $l3
        i32.const 4
        i32.add
        call $f9
        local.get $l4
        br_if $B1
        i32.const 0
        local.set $l4
        br $B0
      end
      local.get $l4
      i32.const -17024
      i32.add
      local.set $l4
    end
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0
    local.get $l4)
  (func $f52 (type $t6) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
    global.get $g0
    i32.const 128
    i32.sub
    local.tee $l5
    global.set $g0
    i32.const -16512
    local.set $l6
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 1
      call $f45
      br_if $B0
      local.get $l5
      i32.const 116
      i32.add
      call $f8
      local.get $l5
      i32.const 104
      i32.add
      call $f8
      local.get $l5
      i32.const 92
      i32.add
      call $f8
      local.get $l5
      i32.const 80
      i32.add
      call $f8
      local.get $l5
      i32.const 44
      i32.add
      call $f8
      local.get $l5
      i32.const 32
      i32.add
      call $f8
      local.get $l5
      i32.const 68
      i32.add
      call $f8
      local.get $l5
      i32.const 56
      i32.add
      call $f8
      local.get $l5
      i32.const 20
      i32.add
      call $f8
      local.get $l5
      i32.const 8
      i32.add
      call $f8
      block $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $p3
        local.get $p0
        i32.load offset=4
        call $f23
        local.tee $l6
        br_if $B1
        block $B2
          local.get $l5
          i32.const 116
          i32.add
          local.get $p0
          i32.const 8
          i32.add
          local.tee $p3
          call $f27
          i32.const -1
          i32.le_s
          br_if $B2
          i32.const -4
          local.set $l6
          br $B1
        end
        local.get $l5
        i32.const 20
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        call $f11
        local.tee $l6
        br_if $B1
        local.get $p0
        local.get $p1
        local.get $p2
        call $f53
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p0
        i32.const 140
        i32.add
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p3
        call $f34
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 104
        i32.add
        local.get $p0
        i32.const 44
        i32.add
        local.tee $l7
        i32.const 1
        call $f32
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 92
        i32.add
        local.get $p0
        i32.const 56
        i32.add
        local.tee $l8
        i32.const 1
        call $f32
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 80
        i32.add
        i32.const 28
        local.get $p1
        local.get $p2
        call $f39
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 44
        i32.add
        local.get $l5
        i32.const 104
        i32.add
        local.get $l5
        i32.const 80
        i32.add
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 44
        i32.add
        local.get $l5
        i32.const 44
        i32.add
        local.get $p0
        i32.const 68
        i32.add
        call $f18
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 80
        i32.add
        i32.const 28
        local.get $p1
        local.get $p2
        call $f39
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 32
        i32.add
        local.get $l5
        i32.const 92
        i32.add
        local.get $l5
        i32.const 80
        i32.add
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 32
        i32.add
        local.get $l5
        i32.const 32
        i32.add
        local.get $p0
        i32.const 80
        i32.add
        call $f18
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 68
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 44
        i32.add
        local.get $l7
        local.get $p0
        i32.const 116
        i32.add
        call $f35
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 56
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 32
        i32.add
        local.get $l8
        local.get $p0
        i32.const 128
        i32.add
        call $f35
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 68
        i32.add
        local.get $l5
        i32.const 56
        i32.add
        call $f31
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 68
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p0
        i32.const 92
        i32.add
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 68
        i32.add
        local.get $l7
        call $f34
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 68
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $l8
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 56
        i32.add
        local.get $l5
        i32.const 68
        i32.add
        call $f18
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p0
        i32.const 152
        i32.add
        call $f33
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 116
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p3
        call $f34
        local.tee $l6
        br_if $B1
        local.get $l5
        i32.const 8
        i32.add
        local.get $l5
        i32.const 116
        i32.add
        local.get $p0
        i32.const 20
        i32.add
        local.get $p3
        local.get $p0
        i32.const 104
        i32.add
        call $f35
        local.tee $l6
        br_if $B1
        block $B3
          local.get $l5
          i32.const 8
          i32.add
          local.get $l5
          i32.const 20
          i32.add
          call $f27
          i32.eqz
          br_if $B3
          i32.const -17280
          local.set $l6
          br $B1
        end
        local.get $l5
        i32.const 116
        i32.add
        local.get $p4
        local.get $p0
        i32.load offset=4
        call $f24
        local.set $l6
      end
      local.get $l6
      i32.const -17152
      i32.add
      local.get $l6
      local.get $l6
      i32.const -128
      i32.gt_s
      select
      local.get $l6
      local.get $l6
      select
      local.set $l6
      local.get $l5
      i32.const 104
      i32.add
      call $f9
      local.get $l5
      i32.const 92
      i32.add
      call $f9
      local.get $l5
      i32.const 80
      i32.add
      call $f9
      local.get $l5
      i32.const 44
      i32.add
      call $f9
      local.get $l5
      i32.const 32
      i32.add
      call $f9
      local.get $l5
      i32.const 116
      i32.add
      call $f9
      local.get $l5
      i32.const 68
      i32.add
      call $f9
      local.get $l5
      i32.const 56
      i32.add
      call $f9
      local.get $l5
      i32.const 8
      i32.add
      call $f9
      local.get $l5
      i32.const 20
      i32.add
      call $f9
    end
    local.get $l5
    i32.const 128
    i32.add
    global.set $g0
    local.get $l6)
  (func $f53 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l3
    global.set $g0
    local.get $p0
    i32.const 152
    i32.add
    local.set $l4
    local.get $l3
    i32.const 4
    i32.add
    call $f8
    block $B0
      block $B1
        local.get $p0
        i32.load offset=160
        br_if $B1
        local.get $p0
        i32.const 8
        i32.add
        local.set $l5
        local.get $p0
        i32.const 140
        i32.add
        local.set $l6
        i32.const 0
        local.set $l7
        loop $L2
          block $B3
            local.get $l7
            i32.const 11
            i32.ne
            br_if $B3
            i32.const -17536
            local.set $l8
            br $B0
          end
          local.get $l4
          local.get $p0
          i32.load offset=4
          i32.const -1
          i32.add
          local.get $p1
          local.get $p2
          call $f39
          local.tee $l8
          br_if $B0
          local.get $l3
          i32.const 4
          i32.add
          local.get $p0
          i32.load offset=4
          i32.const -1
          i32.add
          local.get $p1
          local.get $p2
          call $f39
          local.tee $l8
          br_if $B0
          local.get $l6
          local.get $l4
          local.get $l3
          i32.const 4
          i32.add
          call $f33
          local.tee $l8
          br_if $B0
          local.get $l6
          local.get $l6
          local.get $l5
          call $f34
          local.tee $l8
          br_if $B0
          local.get $l7
          i32.const 1
          i32.add
          local.set $l7
          local.get $l6
          local.get $l6
          local.get $l5
          call $f40
          local.tee $l8
          i32.const -14
          i32.eq
          br_if $L2
        end
        local.get $l8
        br_if $B0
        local.get $l6
        local.get $l6
        local.get $l3
        i32.const 4
        i32.add
        call $f33
        local.tee $l8
        br_if $B0
        local.get $l6
        local.get $l6
        local.get $l5
        call $f34
        local.tee $l8
        br_if $B0
        local.get $l6
        local.get $l6
        local.get $p0
        i32.const 20
        i32.add
        local.get $l5
        local.get $p0
        i32.const 104
        i32.add
        call $f35
        local.set $l8
        br $B0
      end
      local.get $p0
      i32.const 140
      i32.add
      local.tee $l6
      local.get $l6
      local.get $l6
      call $f33
      local.tee $l8
      br_if $B0
      local.get $l6
      local.get $l6
      local.get $p0
      i32.const 8
      i32.add
      local.tee $p0
      call $f34
      local.tee $l8
      br_if $B0
      local.get $l4
      local.get $l4
      local.get $l4
      call $f33
      local.tee $l8
      br_if $B0
      local.get $l4
      local.get $l4
      local.get $p0
      call $f34
      local.set $l8
    end
    local.get $l3
    i32.const 4
    i32.add
    call $f9
    local.get $l3
    i32.const 16
    i32.add
    global.set $g0
    local.get $l8)
  (func $f54 (type $t10) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (result i32)
    (local $l6 i32) (local $l7 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l6
    global.set $g0
    local.get $l6
    i32.const 4
    i32.add
    call $f8
    block $B0
      block $B1
        local.get $p3
        i32.eqz
        br_if $B1
        local.get $l6
        i32.const 4
        i32.add
        local.get $p0
        i32.const 1
        call $f32
        local.tee $l7
        br_if $B0
        local.get $p3
        local.get $p2
        local.get $l6
        i32.const 4
        i32.add
        call $f34
        local.tee $l7
        br_if $B0
      end
      block $B2
        block $B3
          local.get $p4
          i32.eqz
          br_if $B3
          local.get $l6
          i32.const 4
          i32.add
          local.get $p1
          i32.const 1
          call $f32
          local.tee $l7
          br_if $B0
          local.get $p4
          local.get $p2
          local.get $l6
          i32.const 4
          i32.add
          call $f34
          local.set $l7
          local.get $p5
          i32.eqz
          br_if $B0
          local.get $l7
          br_if $B0
          br $B2
        end
        local.get $p5
        br_if $B2
        i32.const 0
        local.set $l7
        br $B0
      end
      local.get $p5
      local.get $p1
      local.get $p0
      call $f40
      local.set $l7
    end
    local.get $l6
    i32.const 4
    i32.add
    call $f9
    local.get $l6
    i32.const 16
    i32.add
    global.set $g0
    local.get $l7)
  (func $f55 (type $t12) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (param $p6 i32) (result i32)
    (local $l7 i32) (local $l8 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l7
    global.set $g0
    local.get $l7
    i32.const 20
    i32.add
    call $f8
    local.get $l7
    i32.const 8
    i32.add
    call $f8
    block $B0
      block $B1
        block $B2
          block $B3
            local.get $p1
            i32.eqz
            br_if $B3
            local.get $p5
            i32.eqz
            br_if $B3
            local.get $p1
            i32.const 50
            local.get $p5
            local.get $p6
            call $f41
            i32.eqz
            br_if $B3
            i32.const -16896
            local.set $p5
            br $B2
          end
          block $B4
            local.get $p2
            i32.eqz
            br_if $B4
            local.get $p5
            i32.eqz
            br_if $B4
            local.get $p2
            i32.const 50
            local.get $p5
            local.get $p6
            call $f41
            i32.eqz
            br_if $B4
            i32.const -16896
            local.set $p5
            br $B2
          end
          local.get $p1
          i32.const 0
          i32.ne
          local.get $p2
          i32.const 0
          i32.ne
          i32.and
          local.set $p6
          block $B5
            local.get $p0
            i32.eqz
            br_if $B5
            local.get $p6
            i32.eqz
            br_if $B5
            local.get $l7
            i32.const 20
            i32.add
            local.get $p1
            local.get $p2
            call $f33
            local.tee $l8
            br_if $B1
            i32.const -16896
            local.set $p5
            local.get $p0
            i32.const 1
            call $f28
            i32.const 1
            i32.lt_s
            br_if $B2
            local.get $l7
            i32.const 20
            i32.add
            local.get $p0
            call $f27
            br_if $B2
          end
          block $B6
            local.get $p0
            i32.eqz
            br_if $B6
            local.get $p3
            i32.eqz
            br_if $B6
            local.get $p4
            i32.eqz
            br_if $B6
            i32.const -16896
            local.set $p5
            local.get $p3
            i32.const 1
            call $f28
            i32.const 1
            i32.lt_s
            br_if $B2
            local.get $p4
            i32.const 1
            call $f28
            i32.const 1
            i32.lt_s
            br_if $B2
            local.get $p3
            local.get $p0
            call $f27
            i32.const -1
            i32.gt_s
            br_if $B2
            local.get $p4
            local.get $p0
            call $f27
            i32.const -1
            i32.gt_s
            br_if $B2
          end
          i32.const 0
          local.set $p5
          local.get $p6
          i32.const 1
          i32.xor
          local.get $p3
          i32.eqz
          i32.or
          br_if $B2
          local.get $p4
          i32.eqz
          br_if $B2
          i32.const -16896
          local.set $p5
          local.get $p1
          i32.const 1
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B2
          local.get $p2
          i32.const 1
          call $f28
          i32.const 1
          i32.lt_s
          br_if $B2
          local.get $l7
          i32.const 20
          i32.add
          local.get $p3
          local.get $p4
          call $f33
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 20
          i32.add
          i32.const 1
          call $f32
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 8
          i32.add
          local.get $p1
          i32.const 1
          call $f32
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 8
          i32.add
          call $f34
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 20
          i32.add
          i32.const 0
          call $f28
          br_if $B2
          local.get $l7
          i32.const 20
          i32.add
          local.get $p3
          local.get $p4
          call $f33
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 20
          i32.add
          i32.const 1
          call $f32
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 8
          i32.add
          local.get $p2
          i32.const 1
          call $f32
          local.tee $l8
          br_if $B1
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 20
          i32.add
          local.get $l7
          i32.const 8
          i32.add
          call $f34
          local.tee $l8
          br_if $B1
          i32.const -16896
          i32.const 0
          local.get $l7
          i32.const 20
          i32.add
          i32.const 0
          call $f28
          select
          local.set $p5
        end
        local.get $l7
        i32.const 20
        i32.add
        call $f9
        local.get $l7
        i32.const 8
        i32.add
        call $f9
        br $B0
      end
      i32.const -16896
      local.get $l8
      i32.const -16896
      i32.add
      local.get $l8
      i32.const -16896
      i32.eq
      select
      local.set $p5
      local.get $l7
      i32.const 20
      i32.add
      call $f9
      local.get $l7
      i32.const 8
      i32.add
      call $f9
    end
    local.get $l7
    i32.const 32
    i32.add
    global.set $g0
    local.get $p5)
  (func $f56 (type $t10) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (result i32)
    (local $l6 i32) (local $l7 i32)
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $l6
    global.set $g0
    local.get $l6
    i32.const 20
    i32.add
    call $f8
    local.get $l6
    i32.const 8
    i32.add
    call $f8
    block $B0
      block $B1
        block $B2
          local.get $p3
          i32.eqz
          br_if $B2
          block $B3
            local.get $p0
            br_if $B3
            i32.const -16512
            local.set $l7
            br $B0
          end
          local.get $l6
          i32.const 20
          i32.add
          local.get $p0
          i32.const 1
          call $f32
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          local.get $p3
          local.get $p2
          call $f31
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          local.get $l6
          i32.const 8
          i32.add
          local.get $l6
          i32.const 20
          i32.add
          call $f34
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          i32.const 0
          call $f28
          i32.eqz
          br_if $B2
          i32.const -16896
          local.set $l7
          br $B0
        end
        block $B4
          local.get $p4
          i32.eqz
          br_if $B4
          block $B5
            local.get $p1
            br_if $B5
            i32.const -16512
            local.set $l7
            br $B0
          end
          local.get $l6
          i32.const 20
          i32.add
          local.get $p1
          i32.const 1
          call $f32
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          local.get $p4
          local.get $p2
          call $f31
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          local.get $l6
          i32.const 8
          i32.add
          local.get $l6
          i32.const 20
          i32.add
          call $f34
          local.tee $l7
          br_if $B1
          local.get $l6
          i32.const 8
          i32.add
          i32.const 0
          call $f28
          i32.eqz
          br_if $B4
          i32.const -16896
          local.set $l7
          br $B0
        end
        block $B6
          local.get $p5
          br_if $B6
          i32.const 0
          local.set $l7
          br $B0
        end
        i32.const -16512
        local.set $l7
        local.get $p0
        i32.eqz
        br_if $B0
        local.get $p1
        i32.eqz
        br_if $B0
        local.get $l6
        i32.const 20
        i32.add
        local.get $p5
        local.get $p1
        call $f33
        local.tee $l7
        br_if $B1
        local.get $l6
        i32.const 20
        i32.add
        local.get $l6
        i32.const 20
        i32.add
        i32.const 1
        call $f32
        local.tee $l7
        br_if $B1
        local.get $l6
        i32.const 20
        i32.add
        local.get $l6
        i32.const 20
        i32.add
        local.get $p0
        call $f34
        local.tee $l7
        br_if $B1
        i32.const -16896
        i32.const 0
        local.get $l6
        i32.const 20
        i32.add
        i32.const 0
        call $f28
        select
        local.set $l7
        br $B0
      end
      local.get $l7
      i32.const -16896
      i32.eq
      br_if $B0
      local.get $l7
      i32.const -16512
      i32.eq
      br_if $B0
      local.get $l7
      i32.const -16896
      i32.add
      local.set $l7
    end
    local.get $l6
    i32.const 20
    i32.add
    call $f9
    local.get $l6
    i32.const 8
    i32.add
    call $f9
    local.get $l6
    i32.const 32
    i32.add
    global.set $g0
    local.get $l7)
  (func $f57 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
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
  (func $f58 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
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
  (func $f59 (type $t3) (result i32)
    i32.const 68460)
  (func $f60 (type $t2) (param $p0 i32) (result i32)
    i32.const 0)
  (func $f61 (type $t3) (result i32)
    memory.size
    i32.const 16
    i32.shl)
  (func $malloc (type $t2) (param $p0 i32) (result i32)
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
                            i32.load offset=68464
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
                                i32.const 68504
                                i32.add
                                local.tee $p0
                                local.get $l4
                                i32.const 68512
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
                                i32.store offset=68464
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
                          i32.load offset=68472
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
                                i32.const 68504
                                i32.add
                                local.tee $l5
                                local.get $p0
                                i32.const 68512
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
                                i32.store offset=68464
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
                              i32.const 68504
                              i32.add
                              local.set $l5
                              i32.const 0
                              i32.load offset=68484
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
                                  i32.store offset=68464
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
                            i32.store offset=68484
                            i32.const 0
                            local.get $l3
                            i32.store offset=68472
                            br $B0
                          end
                          i32.const 0
                          i32.load offset=68468
                          local.tee $l9
                          i32.eqz
                          br_if $B9
                          local.get $l9
                          i32.ctz
                          i32.const 2
                          i32.shl
                          i32.const 68768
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
                        i32.load offset=68468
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
                                i32.const 68768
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
                              i32.const 68768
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
                        i32.load offset=68472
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
                        i32.load offset=68472
                        local.tee $p0
                        local.get $l3
                        i32.lt_u
                        br_if $B41
                        i32.const 0
                        i32.load offset=68484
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
                        i32.store offset=68472
                        i32.const 0
                        local.get $l7
                        i32.store offset=68484
                        local.get $l4
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      block $B44
                        i32.const 0
                        i32.load offset=68476
                        local.tee $l7
                        local.get $l3
                        i32.le_u
                        br_if $B44
                        i32.const 0
                        local.get $l7
                        local.get $l3
                        i32.sub
                        local.tee $l4
                        i32.store offset=68476
                        i32.const 0
                        i32.const 0
                        i32.load offset=68488
                        local.tee $p0
                        local.get $l3
                        i32.add
                        local.tee $l5
                        i32.store offset=68488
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
                          i32.load offset=68936
                          i32.eqz
                          br_if $B46
                          i32.const 0
                          i32.load offset=68944
                          local.set $l4
                          br $B45
                        end
                        i32.const 0
                        i64.const -1
                        i64.store offset=68948 align=4
                        i32.const 0
                        i64.const 17592186048512
                        i64.store offset=68940 align=4
                        i32.const 0
                        local.get $l1
                        i32.const 12
                        i32.add
                        i32.const -16
                        i32.and
                        i32.const 1431655768
                        i32.xor
                        i32.store offset=68936
                        i32.const 0
                        i32.const 0
                        i32.store offset=68956
                        i32.const 0
                        i32.const 0
                        i32.store offset=68908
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
                        i32.load offset=68904
                        local.tee $l4
                        i32.eqz
                        br_if $B47
                        i32.const 0
                        i32.load offset=68896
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
                          i32.load8_u offset=68908
                          i32.const 4
                          i32.and
                          br_if $B49
                          block $B50
                            block $B51
                              block $B52
                                block $B53
                                  block $B54
                                    i32.const 0
                                    i32.load offset=68488
                                    local.tee $l4
                                    i32.eqz
                                    br_if $B54
                                    i32.const 68912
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
                                  call $f66
                                  local.tee $l7
                                  i32.const -1
                                  i32.eq
                                  br_if $B50
                                  local.get $l8
                                  local.set $l2
                                  block $B57
                                    i32.const 0
                                    i32.load offset=68940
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
                                    i32.load offset=68904
                                    local.tee $p0
                                    i32.eqz
                                    br_if $B58
                                    i32.const 0
                                    i32.load offset=68896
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
                                  call $f66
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
                                call $f66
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
                              i32.load offset=68944
                              local.tee $l4
                              i32.add
                              i32.const 0
                              local.get $l4
                              i32.sub
                              i32.and
                              local.tee $l4
                              call $f66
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
                          i32.load offset=68908
                          i32.const 4
                          i32.or
                          i32.store offset=68908
                        end
                        local.get $l8
                        call $f66
                        local.set $l7
                        i32.const 0
                        call $f66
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
                      i32.load offset=68896
                      local.get $l2
                      i32.add
                      local.tee $p0
                      i32.store offset=68896
                      block $B60
                        local.get $p0
                        i32.const 0
                        i32.load offset=68900
                        i32.le_u
                        br_if $B60
                        i32.const 0
                        local.get $p0
                        i32.store offset=68900
                      end
                      block $B61
                        block $B62
                          i32.const 0
                          i32.load offset=68488
                          local.tee $l4
                          i32.eqz
                          br_if $B62
                          i32.const 68912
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
                            i32.load offset=68480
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
                          i32.store offset=68480
                        end
                        i32.const 0
                        local.set $p0
                        i32.const 0
                        local.get $l2
                        i32.store offset=68916
                        i32.const 0
                        local.get $l7
                        i32.store offset=68912
                        i32.const 0
                        i32.const -1
                        i32.store offset=68496
                        i32.const 0
                        i32.const 0
                        i32.load offset=68936
                        i32.store offset=68500
                        i32.const 0
                        i32.const 0
                        i32.store offset=68924
                        loop $L66
                          local.get $p0
                          i32.const 3
                          i32.shl
                          local.tee $l4
                          i32.const 68512
                          i32.add
                          local.get $l4
                          i32.const 68504
                          i32.add
                          local.tee $l5
                          i32.store
                          local.get $l4
                          i32.const 68516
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
                        i32.store offset=68476
                        i32.const 0
                        local.get $l7
                        local.get $l4
                        i32.add
                        local.tee $l4
                        i32.store offset=68488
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
                        i32.load offset=68952
                        i32.store offset=68492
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
                      i32.store offset=68488
                      i32.const 0
                      i32.const 0
                      i32.load offset=68476
                      local.get $l2
                      i32.add
                      local.tee $l7
                      local.get $p0
                      i32.sub
                      local.tee $p0
                      i32.store offset=68476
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
                      i32.load offset=68952
                      i32.store offset=68492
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
                  i32.load offset=68480
                  i32.ge_u
                  br_if $B67
                  i32.const 0
                  local.get $l7
                  i32.store offset=68480
                end
                local.get $l7
                local.get $l2
                i32.add
                local.set $l5
                i32.const 68912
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
                i32.const 68912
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
                i32.store offset=68476
                i32.const 0
                local.get $l7
                local.get $l8
                i32.add
                local.tee $l8
                i32.store offset=68488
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
                i32.load offset=68952
                i32.store offset=68492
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
                i64.load offset=68920 align=4
                i64.store align=4
                local.get $l8
                i32.const 0
                i64.load offset=68912 align=4
                i64.store offset=8 align=4
                i32.const 0
                local.get $l8
                i32.const 8
                i32.add
                i32.store offset=68920
                i32.const 0
                local.get $l2
                i32.store offset=68916
                i32.const 0
                local.get $l7
                i32.store offset=68912
                i32.const 0
                i32.const 0
                i32.store offset=68924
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
                    i32.const 68504
                    i32.add
                    local.set $p0
                    block $B77
                      block $B78
                        i32.const 0
                        i32.load offset=68464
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
                        i32.store offset=68464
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
                  i32.const 68768
                  i32.add
                  local.set $l5
                  block $B80
                    block $B81
                      block $B82
                        i32.const 0
                        i32.load offset=68468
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
                        i32.store offset=68468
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
              i32.load offset=68476
              local.tee $p0
              local.get $l3
              i32.le_u
              br_if $B4
              i32.const 0
              local.get $p0
              local.get $l3
              i32.sub
              local.tee $l4
              i32.store offset=68476
              i32.const 0
              i32.const 0
              i32.load offset=68488
              local.tee $p0
              local.get $l3
              i32.add
              local.tee $l5
              i32.store offset=68488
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
            call $f59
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
          call $f63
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
              i32.const 68768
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
              i32.store offset=68468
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
            i32.const 68504
            i32.add
            local.set $p0
            block $B93
              block $B94
                i32.const 0
                i32.load offset=68464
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
                i32.store offset=68464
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
          i32.const 68768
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
                i32.store offset=68468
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
            i32.const 68768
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
            i32.store offset=68468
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
          i32.const 68504
          i32.add
          local.set $l5
          i32.const 0
          i32.load offset=68484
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
              i32.store offset=68464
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
        i32.store offset=68484
        i32.const 0
        local.get $l4
        i32.store offset=68472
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
  (func $f63 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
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
        i32.load offset=68488
        i32.ne
        br_if $B1
        i32.const 0
        local.get $l5
        i32.store offset=68488
        i32.const 0
        i32.const 0
        i32.load offset=68476
        local.get $p0
        i32.add
        local.tee $p2
        i32.store offset=68476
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
        i32.load offset=68484
        i32.ne
        br_if $B2
        i32.const 0
        local.get $l5
        i32.store offset=68484
        i32.const 0
        i32.const 0
        i32.load offset=68472
        local.get $p0
        i32.add
        local.tee $p2
        i32.store offset=68472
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
              i32.load offset=68464
              i32.const -2
              local.get $p1
              i32.const 3
              i32.shr_u
              i32.rotl
              i32.and
              i32.store offset=68464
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
              i32.const 68768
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
              i32.load offset=68468
              i32.const -2
              local.get $l7
              i32.rotl
              i32.and
              i32.store offset=68468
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
        i32.const 68504
        i32.add
        local.set $p2
        block $B19
          block $B20
            i32.const 0
            i32.load offset=68464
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
            i32.store offset=68464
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
      i32.const 68768
      i32.add
      local.set $p1
      block $B22
        block $B23
          block $B24
            i32.const 0
            i32.load offset=68468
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
            i32.store offset=68468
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
  (func $f64 (type $t4) (param $p0 i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
    block $B0
      local.get $p0
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const -8
      i32.add
      local.tee $l1
      local.get $p0
      i32.const -4
      i32.add
      i32.load
      local.tee $l2
      i32.const -8
      i32.and
      local.tee $p0
      i32.add
      local.set $l3
      block $B1
        local.get $l2
        i32.const 1
        i32.and
        br_if $B1
        local.get $l2
        i32.const 2
        i32.and
        i32.eqz
        br_if $B0
        local.get $l1
        local.get $l1
        i32.load
        local.tee $l4
        i32.sub
        local.tee $l1
        i32.const 0
        i32.load offset=68480
        i32.lt_u
        br_if $B0
        local.get $l4
        local.get $p0
        i32.add
        local.set $p0
        block $B2
          block $B3
            block $B4
              block $B5
                local.get $l1
                i32.const 0
                i32.load offset=68484
                i32.eq
                br_if $B5
                local.get $l1
                i32.load offset=12
                local.set $l2
                block $B6
                  local.get $l4
                  i32.const 255
                  i32.gt_u
                  br_if $B6
                  local.get $l2
                  local.get $l1
                  i32.load offset=8
                  local.tee $l5
                  i32.ne
                  br_if $B4
                  i32.const 0
                  i32.const 0
                  i32.load offset=68464
                  i32.const -2
                  local.get $l4
                  i32.const 3
                  i32.shr_u
                  i32.rotl
                  i32.and
                  i32.store offset=68464
                  br $B1
                end
                local.get $l1
                i32.load offset=24
                local.set $l6
                block $B7
                  local.get $l2
                  local.get $l1
                  i32.eq
                  br_if $B7
                  local.get $l1
                  i32.load offset=8
                  local.tee $l4
                  local.get $l2
                  i32.store offset=12
                  local.get $l2
                  local.get $l4
                  i32.store offset=8
                  br $B2
                end
                block $B8
                  block $B9
                    local.get $l1
                    i32.load offset=20
                    local.tee $l4
                    i32.eqz
                    br_if $B9
                    local.get $l1
                    i32.const 20
                    i32.add
                    local.set $l5
                    br $B8
                  end
                  local.get $l1
                  i32.load offset=16
                  local.tee $l4
                  i32.eqz
                  br_if $B3
                  local.get $l1
                  i32.const 16
                  i32.add
                  local.set $l5
                end
                loop $L10
                  local.get $l5
                  local.set $l7
                  local.get $l4
                  local.tee $l2
                  i32.const 20
                  i32.add
                  local.set $l5
                  local.get $l2
                  i32.load offset=20
                  local.tee $l4
                  br_if $L10
                  local.get $l2
                  i32.const 16
                  i32.add
                  local.set $l5
                  local.get $l2
                  i32.load offset=16
                  local.tee $l4
                  br_if $L10
                end
                local.get $l7
                i32.const 0
                i32.store
                br $B2
              end
              local.get $l3
              i32.load offset=4
              local.tee $l2
              i32.const 3
              i32.and
              i32.const 3
              i32.ne
              br_if $B1
              i32.const 0
              local.get $p0
              i32.store offset=68472
              local.get $l3
              local.get $l2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get $l1
              local.get $p0
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $l3
              local.get $p0
              i32.store
              return
            end
            local.get $l5
            local.get $l2
            i32.store offset=12
            local.get $l2
            local.get $l5
            i32.store offset=8
            br $B1
          end
          i32.const 0
          local.set $l2
        end
        local.get $l6
        i32.eqz
        br_if $B1
        block $B11
          block $B12
            local.get $l1
            local.get $l1
            i32.load offset=28
            local.tee $l5
            i32.const 2
            i32.shl
            i32.const 68768
            i32.add
            local.tee $l4
            i32.load
            i32.ne
            br_if $B12
            local.get $l4
            local.get $l2
            i32.store
            local.get $l2
            br_if $B11
            i32.const 0
            i32.const 0
            i32.load offset=68468
            i32.const -2
            local.get $l5
            i32.rotl
            i32.and
            i32.store offset=68468
            br $B1
          end
          block $B13
            block $B14
              local.get $l6
              i32.load offset=16
              local.get $l1
              i32.ne
              br_if $B14
              local.get $l6
              local.get $l2
              i32.store offset=16
              br $B13
            end
            local.get $l6
            local.get $l2
            i32.store offset=20
          end
          local.get $l2
          i32.eqz
          br_if $B1
        end
        local.get $l2
        local.get $l6
        i32.store offset=24
        block $B15
          local.get $l1
          i32.load offset=16
          local.tee $l4
          i32.eqz
          br_if $B15
          local.get $l2
          local.get $l4
          i32.store offset=16
          local.get $l4
          local.get $l2
          i32.store offset=24
        end
        local.get $l1
        i32.load offset=20
        local.tee $l4
        i32.eqz
        br_if $B1
        local.get $l2
        local.get $l4
        i32.store offset=20
        local.get $l4
        local.get $l2
        i32.store offset=24
      end
      local.get $l1
      local.get $l3
      i32.ge_u
      br_if $B0
      local.get $l3
      i32.load offset=4
      local.tee $l4
      i32.const 1
      i32.and
      i32.eqz
      br_if $B0
      block $B16
        block $B17
          block $B18
            block $B19
              block $B20
                local.get $l4
                i32.const 2
                i32.and
                br_if $B20
                block $B21
                  local.get $l3
                  i32.const 0
                  i32.load offset=68488
                  i32.ne
                  br_if $B21
                  i32.const 0
                  local.get $l1
                  i32.store offset=68488
                  i32.const 0
                  i32.const 0
                  i32.load offset=68476
                  local.get $p0
                  i32.add
                  local.tee $p0
                  i32.store offset=68476
                  local.get $l1
                  local.get $p0
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get $l1
                  i32.const 0
                  i32.load offset=68484
                  i32.ne
                  br_if $B0
                  i32.const 0
                  i32.const 0
                  i32.store offset=68472
                  i32.const 0
                  i32.const 0
                  i32.store offset=68484
                  return
                end
                block $B22
                  local.get $l3
                  i32.const 0
                  i32.load offset=68484
                  local.tee $l6
                  i32.ne
                  br_if $B22
                  i32.const 0
                  local.get $l1
                  i32.store offset=68484
                  i32.const 0
                  i32.const 0
                  i32.load offset=68472
                  local.get $p0
                  i32.add
                  local.tee $p0
                  i32.store offset=68472
                  local.get $l1
                  local.get $p0
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get $l1
                  local.get $p0
                  i32.add
                  local.get $p0
                  i32.store
                  return
                end
                local.get $l4
                i32.const -8
                i32.and
                local.get $p0
                i32.add
                local.set $p0
                local.get $l3
                i32.load offset=12
                local.set $l2
                block $B23
                  local.get $l4
                  i32.const 255
                  i32.gt_u
                  br_if $B23
                  block $B24
                    local.get $l2
                    local.get $l3
                    i32.load offset=8
                    local.tee $l5
                    i32.ne
                    br_if $B24
                    i32.const 0
                    i32.const 0
                    i32.load offset=68464
                    i32.const -2
                    local.get $l4
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store offset=68464
                    br $B17
                  end
                  local.get $l5
                  local.get $l2
                  i32.store offset=12
                  local.get $l2
                  local.get $l5
                  i32.store offset=8
                  br $B17
                end
                local.get $l3
                i32.load offset=24
                local.set $l8
                block $B25
                  local.get $l2
                  local.get $l3
                  i32.eq
                  br_if $B25
                  local.get $l3
                  i32.load offset=8
                  local.tee $l4
                  local.get $l2
                  i32.store offset=12
                  local.get $l2
                  local.get $l4
                  i32.store offset=8
                  br $B18
                end
                block $B26
                  block $B27
                    local.get $l3
                    i32.load offset=20
                    local.tee $l4
                    i32.eqz
                    br_if $B27
                    local.get $l3
                    i32.const 20
                    i32.add
                    local.set $l5
                    br $B26
                  end
                  local.get $l3
                  i32.load offset=16
                  local.tee $l4
                  i32.eqz
                  br_if $B19
                  local.get $l3
                  i32.const 16
                  i32.add
                  local.set $l5
                end
                loop $L28
                  local.get $l5
                  local.set $l7
                  local.get $l4
                  local.tee $l2
                  i32.const 20
                  i32.add
                  local.set $l5
                  local.get $l2
                  i32.load offset=20
                  local.tee $l4
                  br_if $L28
                  local.get $l2
                  i32.const 16
                  i32.add
                  local.set $l5
                  local.get $l2
                  i32.load offset=16
                  local.tee $l4
                  br_if $L28
                end
                local.get $l7
                i32.const 0
                i32.store
                br $B18
              end
              local.get $l3
              local.get $l4
              i32.const -2
              i32.and
              i32.store offset=4
              local.get $l1
              local.get $p0
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $l1
              local.get $p0
              i32.add
              local.get $p0
              i32.store
              br $B16
            end
            i32.const 0
            local.set $l2
          end
          local.get $l8
          i32.eqz
          br_if $B17
          block $B29
            block $B30
              local.get $l3
              local.get $l3
              i32.load offset=28
              local.tee $l5
              i32.const 2
              i32.shl
              i32.const 68768
              i32.add
              local.tee $l4
              i32.load
              i32.ne
              br_if $B30
              local.get $l4
              local.get $l2
              i32.store
              local.get $l2
              br_if $B29
              i32.const 0
              i32.const 0
              i32.load offset=68468
              i32.const -2
              local.get $l5
              i32.rotl
              i32.and
              i32.store offset=68468
              br $B17
            end
            block $B31
              block $B32
                local.get $l8
                i32.load offset=16
                local.get $l3
                i32.ne
                br_if $B32
                local.get $l8
                local.get $l2
                i32.store offset=16
                br $B31
              end
              local.get $l8
              local.get $l2
              i32.store offset=20
            end
            local.get $l2
            i32.eqz
            br_if $B17
          end
          local.get $l2
          local.get $l8
          i32.store offset=24
          block $B33
            local.get $l3
            i32.load offset=16
            local.tee $l4
            i32.eqz
            br_if $B33
            local.get $l2
            local.get $l4
            i32.store offset=16
            local.get $l4
            local.get $l2
            i32.store offset=24
          end
          local.get $l3
          i32.load offset=20
          local.tee $l4
          i32.eqz
          br_if $B17
          local.get $l2
          local.get $l4
          i32.store offset=20
          local.get $l4
          local.get $l2
          i32.store offset=24
        end
        local.get $l1
        local.get $p0
        i32.const 1
        i32.or
        i32.store offset=4
        local.get $l1
        local.get $p0
        i32.add
        local.get $p0
        i32.store
        local.get $l1
        local.get $l6
        i32.ne
        br_if $B16
        i32.const 0
        local.get $p0
        i32.store offset=68472
        return
      end
      block $B34
        local.get $p0
        i32.const 255
        i32.gt_u
        br_if $B34
        local.get $p0
        i32.const -8
        i32.and
        i32.const 68504
        i32.add
        local.set $l2
        block $B35
          block $B36
            i32.const 0
            i32.load offset=68464
            local.tee $l4
            i32.const 1
            local.get $p0
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee $p0
            i32.and
            br_if $B36
            i32.const 0
            local.get $l4
            local.get $p0
            i32.or
            i32.store offset=68464
            local.get $l2
            local.set $p0
            br $B35
          end
          local.get $l2
          i32.load offset=8
          local.set $p0
        end
        local.get $l2
        local.get $l1
        i32.store offset=8
        local.get $p0
        local.get $l1
        i32.store offset=12
        local.get $l1
        local.get $l2
        i32.store offset=12
        local.get $l1
        local.get $p0
        i32.store offset=8
        return
      end
      i32.const 31
      local.set $l2
      block $B37
        local.get $p0
        i32.const 16777215
        i32.gt_u
        br_if $B37
        local.get $p0
        i32.const 38
        local.get $p0
        i32.const 8
        i32.shr_u
        i32.clz
        local.tee $l2
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        local.get $l2
        i32.const 1
        i32.shl
        i32.sub
        i32.const 62
        i32.add
        local.set $l2
      end
      local.get $l1
      local.get $l2
      i32.store offset=28
      local.get $l1
      i64.const 0
      i64.store offset=16 align=4
      local.get $l2
      i32.const 2
      i32.shl
      i32.const 68768
      i32.add
      local.set $l5
      block $B38
        block $B39
          block $B40
            block $B41
              i32.const 0
              i32.load offset=68468
              local.tee $l4
              i32.const 1
              local.get $l2
              i32.shl
              local.tee $l3
              i32.and
              br_if $B41
              i32.const 0
              local.get $l4
              local.get $l3
              i32.or
              i32.store offset=68468
              local.get $l5
              local.get $l1
              i32.store
              i32.const 8
              local.set $p0
              i32.const 24
              local.set $l2
              br $B40
            end
            local.get $p0
            i32.const 0
            i32.const 25
            local.get $l2
            i32.const 1
            i32.shr_u
            i32.sub
            local.get $l2
            i32.const 31
            i32.eq
            select
            i32.shl
            local.set $l2
            local.get $l5
            i32.load
            local.set $l5
            loop $L42
              local.get $l5
              local.tee $l4
              i32.load offset=4
              i32.const -8
              i32.and
              local.get $p0
              i32.eq
              br_if $B39
              local.get $l2
              i32.const 29
              i32.shr_u
              local.set $l5
              local.get $l2
              i32.const 1
              i32.shl
              local.set $l2
              local.get $l4
              local.get $l5
              i32.const 4
              i32.and
              i32.add
              local.tee $l3
              i32.load offset=16
              local.tee $l5
              br_if $L42
            end
            local.get $l3
            i32.const 16
            i32.add
            local.get $l1
            i32.store
            i32.const 8
            local.set $p0
            i32.const 24
            local.set $l2
            local.get $l4
            local.set $l5
          end
          local.get $l1
          local.set $l4
          local.get $l1
          local.set $l3
          br $B38
        end
        local.get $l4
        i32.load offset=8
        local.tee $l5
        local.get $l1
        i32.store offset=12
        local.get $l4
        local.get $l1
        i32.store offset=8
        i32.const 0
        local.set $l3
        i32.const 24
        local.set $p0
        i32.const 8
        local.set $l2
      end
      local.get $l1
      local.get $l2
      i32.add
      local.get $l5
      i32.store
      local.get $l1
      local.get $l4
      i32.store offset=12
      local.get $l1
      local.get $p0
      i32.add
      local.get $l3
      i32.store
      i32.const 0
      i32.const 0
      i32.load offset=68496
      i32.const -1
      i32.add
      local.tee $l1
      i32.const -1
      local.get $l1
      select
      i32.store offset=68496
    end)
  (func $f65 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i64)
    block $B0
      block $B1
        local.get $p0
        br_if $B1
        i32.const 0
        local.set $l2
        br $B0
      end
      local.get $p0
      i64.extend_i32_u
      local.get $p1
      i64.extend_i32_u
      i64.mul
      local.tee $l3
      i32.wrap_i64
      local.set $l2
      local.get $p1
      local.get $p0
      i32.or
      i32.const 65536
      i32.lt_u
      br_if $B0
      i32.const -1
      local.get $l2
      local.get $l3
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 0
      i32.ne
      select
      local.set $l2
    end
    block $B2
      local.get $l2
      call $malloc
      local.tee $p0
      i32.eqz
      br_if $B2
      local.get $p0
      i32.const -4
      i32.add
      i32.load8_u
      i32.const 3
      i32.and
      i32.eqz
      br_if $B2
      local.get $p0
      i32.const 0
      local.get $l2
      call $f58
      drop
    end
    local.get $p0)
  (func $f66 (type $t2) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    i32.const 0
    i32.load offset=68456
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
        call $f61
        i32.le_u
        br_if $B0
        local.get $p0
        call $f60
        br_if $B0
      end
      call $f59
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 0
    local.get $p0
    i32.store offset=68456
    local.get $l1)
  (func $emscripten_stack_init (type $t7)
    i32.const 65536
    global.set $g2
    i32.const 0
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    global.set $g1)
  (func $emscripten_stack_get_free (type $t3) (result i32)
    global.get $g0
    global.get $g1
    i32.sub)
  (func $emscripten_stack_get_base (type $t3) (result i32)
    global.get $g2)
  (func $emscripten_stack_get_end (type $t3) (result i32)
    global.get $g1)
  (func $_emscripten_stack_restore (type $t4) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t3) (result i32)
    global.get $g0)
  (func $f73 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
    i32.const 0
    local.get $p0
    local.get $p0
    i32.const 153
    i32.gt_u
    select
    i32.const 1
    i32.shl
    i32.const 68144
    i32.add
    i32.load16_u
    i32.const 66224
    i32.add)
  (func $strerror (type $t2) (param $p0 i32) (result i32)
    local.get $p0
    local.get $p0
    call $f73)
  (table $__indirect_function_table 3 3 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 65536))
  (global $g1 (mut i32) (i32.const 0))
  (global $g2 (mut i32) (i32.const 0))
  (global $__heap_base i32 (i32.const 68960))
  (export "memory" (memory 0))
  (export "eval_rsa_pub_priv" (func $eval_rsa_pub_priv))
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
  (elem $e0 (i32.const 1) func $f2 $f58)
  (data $d0 (i32.const 65536) "\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\05\00\00\00\07\00\00\00\0b\00\00\00\0d\00\00\00\11\00\00\00\13\00\00\00\17\00\00\00\1d\00\00\00\1f\00\00\00%\00\00\00)\00\00\00+\00\00\00/\00\00\005\00\00\00;\00\00\00=\00\00\00C\00\00\00G\00\00\00I\00\00\00O\00\00\00S\00\00\00Y\00\00\00a\00\00\00e\00\00\00g\00\00\00k\00\00\00m\00\00\00q\00\00\00\7f\00\00\00\83\00\00\00\89\00\00\00\8b\00\00\00\95\00\00\00\97\00\00\00\9d\00\00\00\a3\00\00\00\a7\00\00\00\ad\00\00\00\b3\00\00\00\b5\00\00\00\bf\00\00\00\c1\00\00\00\c5\00\00\00\c7\00\00\00\d3\00\00\00\df\00\00\00\e3\00\00\00\e5\00\00\00\e9\00\00\00\ef\00\00\00\f1\00\00\00\fb\00\00\00\01\01\00\00\07\01\00\00\0d\01\00\00\0f\01\00\00\15\01\00\00\19\01\00\00\1b\01\00\00%\01\00\003\01\00\007\01\00\009\01\00\00=\01\00\00K\01\00\00Q\01\00\00[\01\00\00]\01\00\00a\01\00\00g\01\00\00o\01\00\00u\01\00\00{\01\00\00\7f\01\00\00\85\01\00\00\8d\01\00\00\91\01\00\00\99\01\00\00\a3\01\00\00\a5\01\00\00\af\01\00\00\b1\01\00\00\b7\01\00\00\bb\01\00\00\c1\01\00\00\c9\01\00\00\cd\01\00\00\cf\01\00\00\d3\01\00\00\df\01\00\00\e7\01\00\00\eb\01\00\00\f3\01\00\00\f7\01\00\00\fd\01\00\00\09\02\00\00\0b\02\00\00\1d\02\00\00#\02\00\00-\02\00\003\02\00\009\02\00\00;\02\00\00A\02\00\00K\02\00\00Q\02\00\00W\02\00\00Y\02\00\00_\02\00\00e\02\00\00i\02\00\00k\02\00\00w\02\00\00\81\02\00\00\83\02\00\00\87\02\00\00\8d\02\00\00\93\02\00\00\95\02\00\00\a1\02\00\00\a5\02\00\00\ab\02\00\00\b3\02\00\00\bd\02\00\00\c5\02\00\00\cf\02\00\00\d7\02\00\00\dd\02\00\00\e3\02\00\00\e7\02\00\00\ef\02\00\00\f5\02\00\00\f9\02\00\00\01\03\00\00\05\03\00\00\13\03\00\00\1d\03\00\00)\03\00\00+\03\00\005\03\00\007\03\00\00;\03\00\00=\03\00\00G\03\00\00U\03\00\00Y\03\00\00[\03\00\00_\03\00\00m\03\00\00q\03\00\00s\03\00\00w\03\00\00\8b\03\00\00\8f\03\00\00\97\03\00\00\a1\03\00\00\a9\03\00\00\ad\03\00\00\b3\03\00\00\b9\03\00\00\c7\03\00\00\cb\03\00\00\d1\03\00\00\d7\03\00\00\df\03\00\00\e5\03\00\00\99\ff\ff\ffNo error information\00Illegal byte sequence\00Domain error\00Result not representable\00Not a tty\00Permission denied\00Operation not permitted\00No such file or directory\00No such process\00File exists\00Value too large for data type\00No space left on device\00Out of memory\00Resource busy\00Interrupted system call\00Resource temporarily unavailable\00Invalid seek\00Cross-device link\00Read-only file system\00Directory not empty\00Connection reset by peer\00Operation timed out\00Connection refused\00Host is down\00Host is unreachable\00Address in use\00Broken pipe\00I/O error\00No such device or address\00Block device required\00No such device\00Not a directory\00Is a directory\00Text file busy\00Exec format error\00Invalid argument\00Argument list too long\00Symbolic link loop\00Filename too long\00Too many open files in system\00No file descriptors available\00Bad file descriptor\00No child process\00Bad address\00File too large\00Too many links\00No locks available\00Resource deadlock would occur\00State not recoverable\00Previous owner died\00Operation canceled\00Function not implemented\00No message of desired type\00Identifier removed\00Device not a stream\00No data available\00Device timeout\00Out of streams resources\00Link has been severed\00Protocol error\00Bad message\00File descriptor in bad state\00Not a socket\00Destination address required\00Message too large\00Protocol wrong type for socket\00Protocol not available\00Protocol not supported\00Socket type not supported\00Not supported\00Protocol family not supported\00Address family not supported by protocol\00Address not available\00Network is down\00Network unreachable\00Connection reset by network\00Connection aborted\00No buffer space available\00Socket is connected\00Socket not connected\00Cannot send after socket shutdown\00Operation already in progress\00Operation in progress\00Stale file handle\00Remote I/O error\00Quota exceeded\00No medium found\00Wrong medium type\00Multihop attempted\00Required key not available\00Key has expired\00Key has been revoked\00Key was rejected by service\00\00\00\00\00\00\00\00\00\a5\02[\00\f0\01\b5\05\8c\05%\01\83\06\1d\03\94\04\ff\00\c7\031\03\0b\06\bc\01\8f\01\7f\03\ca\04+\00\da\06\af\00B\03N\03\dc\01\0e\04\15\00\a1\06\0d\01\94\02\0b\028\06d\02\bc\02\ff\02]\03\e7\04\0b\07\cf\02\cb\05\ef\05\db\05\e1\02\1e\06E\02\85\00\82\02l\03o\04\f1\00\f3\03\18\05\d9\00\da\03L\06T\02{\01\9d\03\bd\04\00\00Q\00\15\02\bb\00\b3\03m\00\ff\01\85\04/\05\f9\048\00e\01F\01\9f\00\b7\06\a8\01s\02S\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00!\04\00\00\00\00\00\00\00\00/\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\005\04G\04V\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\a0\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00F\05`\05n\05a\06\00\00\cf\01\00\00\00\00\00\00\00\00\c9\06\e9\06\f9\06\1e\079\07I\07^\07")
  (data $d1 (i32.const 68452) "9\05\00\00`\0d\01\00"))
