(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func (result i32)))
  (type $t2 (func (param i32 i32 i32) (result i32)))
  (type $t3 (func (param i32)))
  (func $f0 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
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
    local.set $l2
    local.get $l1
    local.get $p0
    i32.load8_u offset=4
    local.get $p0
    i32.load8_u offset=5
    i32.const 8
    i32.shl
    i32.or
    local.get $p0
    i32.load8_u offset=6
    i32.const 16
    i32.shl
    local.get $p0
    i32.load8_u offset=7
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.set $p0
    local.get $l2
    i32.store8
    local.get $l1
    local.get $l2
    i32.const 8
    i32.shr_u
    i32.store8 offset=1
    local.get $l1
    local.get $l2
    i32.const 16
    i32.shr_u
    i32.store8 offset=2
    local.get $l1
    local.get $l2
    i32.const 24
    i32.shr_u
    i32.store8 offset=3
    local.get $l1
    local.get $p0
    i32.store8 offset=4
    local.get $l1
    local.get $p0
    i32.const 8
    i32.shr_u
    i32.store8 offset=5
    local.get $l1
    local.get $p0
    i32.const 16
    i32.shr_u
    i32.store8 offset=6
    local.get $l1
    local.get $p0
    i32.const 24
    i32.shr_u
    i32.store8 offset=7
    local.get $l1
    i32.load
    local.set $p0
    local.get $l1
    i32.load offset=4
    global.set $g1
    local.get $p0
    return)
  (func $f1 (type $t2) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l5
    local.tee $l3
    local.get $p0
    i32.store offset=8
    local.get $l3
    local.get $p1
    i32.store offset=12
    local.get $l5
    local.get $p2
    i32.store offset=4
    local.get $l5
    local.tee $p2
    i32.load offset=8
    local.set $p0
    local.get $p2
    i32.load offset=12
    local.set $p1
    local.get $p2
    i32.load offset=4
    local.set $l3
    local.get $p0
    local.set $p2
    local.get $l3
    i32.const 31
    i32.and
    local.set $l4
    local.get $l3
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if $I0 (result i32)
      local.get $p2
      local.get $l4
      i32.shl
      local.set $l3
      i32.const 0
    else
      i32.const 1
      local.get $l4
      i32.shl
      i32.const 1
      i32.sub
      local.get $p2
      i32.const 32
      local.get $l4
      i32.sub
      i32.shr_u
      i32.and
      local.get $p1
      local.get $l4
      i32.shl
      i32.or
      local.set $l3
      local.get $p2
      local.get $l4
      i32.shl
    end
    local.set $l6
    local.get $l3
    local.set $p0
    local.get $l5
    i32.load offset=12
    local.set $p2
    local.get $l5
    i32.load offset=8
    local.set $p1
    i32.const 64
    local.get $l5
    i32.load offset=4
    i32.sub
    local.tee $l3
    i32.const 31
    i32.and
    local.set $l4
    local.get $l3
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if $I1 (result i32)
      i32.const 0
      local.set $l3
      local.get $p2
      local.get $l4
      i32.shr_u
    else
      local.get $p2
      local.get $l4
      i32.shr_u
      local.set $l3
      i32.const 1
      local.get $l4
      i32.shl
      i32.const 1
      i32.sub
      local.get $p2
      i32.and
      i32.const 32
      local.get $l4
      i32.sub
      i32.shl
      local.get $p1
      local.get $l4
      i32.shr_u
      i32.or
    end
    local.set $p1
    local.get $p0
    local.get $l3
    i32.or
    global.set $g1
    local.get $l6
    local.get $p1
    i32.or
    return)
  (func $entry (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l8
    global.set $g0
    local.get $l8
    i32.const 0
    i32.store8 offset=15
    block $B0
      local.get $p0
      i32.const 0
      i32.le_s
      br_if $B0
      loop $L1
        global.get $g0
        i32.const 96
        i32.sub
        local.tee $l1
        global.set $g0
        local.get $l1
        local.get $l8
        i32.const 7
        i32.add
        i32.store offset=92
        local.get $l1
        local.get $l8
        i32.const 15
        i32.add
        i32.store offset=88
        local.get $l1
        i32.const 1
        i32.store offset=80
        local.get $l1
        i32.const 0
        i32.store offset=84
        local.get $l1
        i32.const 256
        i32.store offset=76
        local.get $l1
        i32.const 1886610805
        i32.store offset=64
        local.get $l1
        i32.const 1936682341
        i32.store offset=68
        local.get $l1
        i32.const 1852075885
        i32.store offset=56
        local.get $l1
        i32.const 1685025377
        i32.store offset=60
        local.get $l1
        i32.const 1852142177
        i32.store offset=48
        local.get $l1
        i32.const 1819895653
        i32.store offset=52
        local.get $l1
        i32.const 2037671283
        i32.store offset=40
        local.get $l1
        i32.const 1952801890
        i32.store offset=44
        local.get $l1
        i32.load offset=76
        call $f0
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=24
        local.get $l1
        global.get $g1
        i32.store offset=28
        local.get $l1
        i32.load offset=76
        i32.const 8
        i32.add
        call $f0
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=16
        local.get $l1
        global.get $g1
        i32.store offset=20
        local.get $l1
        local.get $l1
        i32.load offset=84
        drop
        local.get $l1
        i32.load offset=80
        local.get $l1
        i32.load offset=88
        i32.add
        local.get $l1
        i32.load offset=84
        drop
        local.get $l1
        i32.load offset=80
        i32.const 7
        i32.and
        i32.sub
        i32.store offset=4
        local.get $l1
        local.get $l1
        i32.load offset=84
        drop
        local.get $l1
        i32.load offset=80
        i32.const 7
        i32.and
        i32.store
        local.get $l1
        i32.load offset=84
        local.set $l6
        local.get $l1
        i32.load offset=80
        local.set $l5
        local.get $l5
        i32.const 24
        i32.shl
        local.set $l3
        i32.const 0
        local.set $l2
        local.get $l1
        local.tee $l5
        local.get $l2
        i32.store offset=32
        local.get $l5
        local.get $l3
        i32.store offset=36
        local.get $l1
        i32.load offset=16
        local.set $l2
        local.get $l1
        i32.load offset=20
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l5
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=24
        local.set $l2
        local.get $l1
        i32.load offset=28
        local.set $l5
        local.get $l1
        i32.load offset=52
        local.set $l6
        local.get $l2
        local.get $l1
        i32.load offset=48
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=52
        local.get $l1
        i32.load offset=16
        local.set $l2
        local.get $l1
        i32.load offset=20
        local.set $l6
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l2
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=24
        local.set $l2
        local.get $l1
        i32.load offset=28
        local.set $l3
        local.get $l1
        i32.load offset=68
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=64
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        local.get $l3
        local.get $l5
        i32.xor
        i32.store offset=68
        loop $L2
          local.get $l1
          i32.load offset=88
          local.get $l1
          i32.load offset=4
          i32.ne
          if $I3
            local.get $l1
            i32.load offset=88
            call $f0
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=8
            local.get $l1
            global.get $g1
            i32.store offset=12
            local.get $l1
            i32.load offset=8
            local.set $l2
            local.get $l1
            i32.load offset=12
            local.set $l6
            local.get $l1
            i32.load offset=44
            local.set $l5
            local.get $l2
            local.get $l1
            i32.load offset=40
            i32.xor
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            local.get $l5
            local.get $l6
            i32.xor
            i32.store offset=44
            local.get $l1
            i32.load offset=56
            local.set $l4
            local.get $l1
            i32.load offset=60
            local.set $l5
            local.get $l1
            i32.load offset=64
            local.set $l3
            local.get $l5
            local.get $l1
            i32.load offset=68
            i32.add
            local.set $l2
            local.get $l4
            local.get $l3
            local.tee $l7
            i32.add
            local.tee $l4
            local.set $l3
            local.get $l1
            local.get $l3
            i32.store offset=64
            local.get $l1
            local.get $l4
            local.get $l7
            i32.lt_u
            if $I4 (result i32)
              local.get $l2
              i32.const 1
              i32.add
            else
              local.get $l2
            end
            i32.store offset=68
            local.get $l1
            i32.load offset=56
            local.get $l1
            i32.load offset=60
            i32.const 13
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            global.get $g1
            i32.store offset=60
            local.get $l1
            i32.load offset=64
            local.set $l4
            local.get $l1
            i32.load offset=68
            local.set $l2
            local.get $l1
            i32.load offset=60
            local.set $l6
            local.get $l4
            local.get $l1
            i32.load offset=56
            i32.xor
            local.set $l4
            local.get $l1
            local.get $l4
            i32.store offset=56
            local.get $l1
            local.get $l2
            local.get $l6
            i32.xor
            i32.store offset=60
            local.get $l1
            i32.load offset=64
            local.get $l1
            i32.load offset=68
            i32.const 32
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=64
            local.get $l1
            global.get $g1
            i32.store offset=68
            local.get $l1
            i32.load offset=40
            local.set $l2
            local.get $l1
            i32.load offset=44
            local.set $l6
            local.get $l1
            i32.load offset=48
            local.set $l3
            local.get $l1
            i32.load offset=52
            local.set $l5
            local.get $l5
            local.get $l6
            i32.add
            local.set $l4
            local.get $l2
            local.get $l3
            local.tee $l7
            i32.add
            local.tee $l3
            local.get $l7
            i32.lt_u
            if $I5 (result i32)
              local.get $l4
              i32.const 1
              i32.add
            else
              local.get $l4
            end
            local.set $l4
            local.get $l1
            local.tee $l2
            local.get $l3
            i32.store offset=48
            local.get $l2
            local.get $l4
            i32.store offset=52
            local.get $l1
            i32.load offset=40
            local.get $l1
            i32.load offset=44
            i32.const 16
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            global.get $g1
            i32.store offset=44
            local.get $l1
            i32.load offset=48
            local.set $l3
            local.get $l1
            i32.load offset=52
            local.set $l4
            local.get $l1
            i32.load offset=44
            local.set $l2
            local.get $l3
            local.get $l1
            i32.load offset=40
            i32.xor
            local.set $l3
            local.get $l1
            local.get $l3
            i32.store offset=40
            local.get $l1
            local.get $l2
            local.get $l4
            i32.xor
            i32.store offset=44
            local.get $l1
            i32.load offset=40
            local.set $l4
            local.get $l1
            i32.load offset=44
            local.set $l2
            local.get $l1
            i32.load offset=64
            local.set $l5
            local.get $l2
            local.get $l1
            i32.load offset=68
            i32.add
            local.set $l3
            local.get $l4
            local.get $l5
            local.tee $l7
            i32.add
            local.tee $l5
            local.get $l7
            i32.lt_u
            if $I6 (result i32)
              local.get $l3
              i32.const 1
              i32.add
            else
              local.get $l3
            end
            local.set $l3
            local.get $l1
            local.tee $l4
            local.get $l5
            i32.store offset=64
            local.get $l4
            local.get $l3
            i32.store offset=68
            local.get $l1
            i32.load offset=40
            local.get $l1
            i32.load offset=44
            i32.const 21
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            global.get $g1
            i32.store offset=44
            local.get $l1
            i32.load offset=64
            local.set $l2
            local.get $l1
            i32.load offset=68
            local.set $l3
            local.get $l1
            i32.load offset=44
            local.set $l4
            local.get $l1
            i32.load offset=40
            local.get $l2
            i32.xor
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            local.get $l3
            local.get $l4
            i32.xor
            i32.store offset=44
            local.get $l1
            i32.load offset=56
            local.set $l3
            local.get $l1
            i32.load offset=60
            local.set $l4
            local.get $l1
            i32.load offset=48
            local.set $l6
            local.get $l1
            i32.load offset=52
            local.set $l2
            local.get $l2
            local.get $l4
            i32.add
            local.set $l5
            local.get $l3
            local.get $l6
            local.tee $l7
            i32.add
            local.tee $l6
            local.get $l7
            i32.lt_u
            if $I7 (result i32)
              local.get $l5
              i32.const 1
              i32.add
            else
              local.get $l5
            end
            local.set $l5
            local.get $l1
            local.tee $l3
            local.get $l6
            i32.store offset=48
            local.get $l3
            local.get $l5
            i32.store offset=52
            local.get $l1
            i32.load offset=56
            local.get $l1
            i32.load offset=60
            i32.const 17
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            global.get $g1
            i32.store offset=60
            local.get $l1
            i32.load offset=48
            local.set $l2
            local.get $l1
            i32.load offset=52
            local.set $l5
            local.get $l1
            i32.load offset=60
            local.set $l3
            local.get $l1
            i32.load offset=56
            local.get $l2
            i32.xor
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            local.get $l3
            local.get $l5
            i32.xor
            i32.store offset=60
            local.get $l1
            i32.load offset=48
            local.get $l1
            i32.load offset=52
            i32.const 32
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=48
            local.get $l1
            global.get $g1
            i32.store offset=52
            local.get $l1
            i32.load offset=56
            local.set $l2
            local.get $l1
            i32.load offset=60
            local.set $l3
            local.get $l1
            i32.load offset=64
            local.set $l5
            local.get $l1
            i32.load offset=68
            local.set $l4
            local.get $l3
            local.get $l4
            i32.add
            local.set $l6
            local.get $l2
            local.get $l5
            local.tee $l7
            i32.add
            local.tee $l2
            local.set $l4
            local.get $l1
            local.get $l4
            i32.store offset=64
            local.get $l1
            local.get $l2
            local.get $l7
            i32.lt_u
            if $I8 (result i32)
              local.get $l6
              i32.const 1
              i32.add
            else
              local.get $l6
            end
            i32.store offset=68
            local.get $l1
            i32.load offset=56
            local.get $l1
            i32.load offset=60
            i32.const 13
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            global.get $g1
            i32.store offset=60
            local.get $l1
            i32.load offset=64
            local.set $l2
            local.get $l1
            i32.load offset=68
            local.set $l6
            local.get $l1
            i32.load offset=60
            local.set $l5
            local.get $l2
            local.get $l1
            i32.load offset=56
            i32.xor
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            local.get $l5
            local.get $l6
            i32.xor
            i32.store offset=60
            local.get $l1
            i32.load offset=64
            local.get $l1
            i32.load offset=68
            i32.const 32
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=64
            local.get $l1
            global.get $g1
            i32.store offset=68
            local.get $l1
            i32.load offset=40
            local.set $l4
            local.get $l1
            i32.load offset=44
            local.set $l5
            local.get $l1
            i32.load offset=48
            local.set $l3
            local.get $l5
            local.get $l1
            i32.load offset=52
            i32.add
            local.set $l2
            local.get $l4
            local.get $l3
            local.tee $l7
            i32.add
            local.tee $l4
            local.set $l3
            local.get $l1
            local.get $l3
            i32.store offset=48
            local.get $l1
            local.get $l4
            local.get $l7
            i32.lt_u
            if $I9 (result i32)
              local.get $l2
              i32.const 1
              i32.add
            else
              local.get $l2
            end
            i32.store offset=52
            local.get $l1
            i32.load offset=40
            local.get $l1
            i32.load offset=44
            i32.const 16
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            global.get $g1
            i32.store offset=44
            local.get $l1
            i32.load offset=48
            local.set $l4
            local.get $l1
            i32.load offset=52
            local.set $l2
            local.get $l1
            i32.load offset=44
            local.set $l6
            local.get $l4
            local.get $l1
            i32.load offset=40
            i32.xor
            local.set $l4
            local.get $l1
            local.get $l4
            i32.store offset=40
            local.get $l1
            local.get $l2
            local.get $l6
            i32.xor
            i32.store offset=44
            local.get $l1
            i32.load offset=40
            local.set $l2
            local.get $l1
            i32.load offset=44
            local.set $l6
            local.get $l1
            i32.load offset=64
            local.set $l3
            local.get $l1
            i32.load offset=68
            local.set $l5
            local.get $l5
            local.get $l6
            i32.add
            local.set $l4
            local.get $l2
            local.get $l3
            local.tee $l7
            i32.add
            local.tee $l3
            local.get $l7
            i32.lt_u
            if $I10 (result i32)
              local.get $l4
              i32.const 1
              i32.add
            else
              local.get $l4
            end
            local.set $l4
            local.get $l1
            local.tee $l2
            local.get $l3
            i32.store offset=64
            local.get $l2
            local.get $l4
            i32.store offset=68
            local.get $l1
            i32.load offset=40
            local.get $l1
            i32.load offset=44
            i32.const 21
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=40
            local.get $l1
            global.get $g1
            i32.store offset=44
            local.get $l1
            i32.load offset=64
            local.set $l3
            local.get $l1
            i32.load offset=68
            local.set $l4
            local.get $l1
            i32.load offset=44
            local.set $l2
            local.get $l3
            local.get $l1
            i32.load offset=40
            i32.xor
            local.set $l3
            local.get $l1
            local.get $l3
            i32.store offset=40
            local.get $l1
            local.get $l2
            local.get $l4
            i32.xor
            i32.store offset=44
            local.get $l1
            local.set $l4
            local.get $l1
            i32.load offset=56
            local.set $l5
            local.get $l1
            i32.load offset=60
            local.set $l2
            local.get $l1
            i32.load offset=48
            local.set $l6
            local.get $l2
            local.get $l1
            i32.load offset=52
            i32.add
            local.set $l3
            local.get $l5
            local.get $l6
            local.tee $l7
            i32.add
            local.tee $l5
            local.get $l7
            i32.lt_u
            if $I11 (result i32)
              local.get $l3
              i32.const 1
              i32.add
            else
              local.get $l3
            end
            local.set $l3
            local.get $l4
            local.get $l5
            i32.store offset=48
            local.get $l4
            local.get $l3
            i32.store offset=52
            local.get $l1
            i32.load offset=56
            local.get $l1
            i32.load offset=60
            i32.const 17
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            global.get $g1
            i32.store offset=60
            local.get $l1
            i32.load offset=48
            local.set $l2
            local.get $l1
            i32.load offset=52
            local.set $l3
            local.get $l1
            i32.load offset=60
            local.set $l4
            local.get $l1
            i32.load offset=56
            local.get $l2
            i32.xor
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=56
            local.get $l1
            local.get $l3
            local.get $l4
            i32.xor
            i32.store offset=60
            local.get $l1
            i32.load offset=48
            local.get $l1
            i32.load offset=52
            i32.const 32
            call $f1
            local.set $l2
            local.get $l1
            local.get $l2
            i32.store offset=48
            local.get $l1
            global.get $g1
            i32.store offset=52
            local.get $l1
            i32.load offset=8
            local.set $l3
            local.get $l1
            i32.load offset=12
            local.set $l4
            local.get $l1
            i32.load offset=68
            local.set $l2
            local.get $l3
            local.get $l1
            i32.load offset=64
            i32.xor
            local.set $l3
            local.get $l1
            local.get $l3
            i32.store offset=64
            local.get $l1
            local.get $l2
            local.get $l4
            i32.xor
            i32.store offset=68
            local.get $l1
            local.get $l1
            i32.load offset=88
            i32.const 8
            i32.add
            i32.store offset=88
            br $L2
          end
        end
        block $B12
          block $B13
            block $B14
              block $B15
                block $B16
                  block $B17
                    block $B18
                      block $B19
                        local.get $l1
                        i32.load
                        i32.const 1
                        i32.sub
                        br_table $B13 $B14 $B15 $B16 $B17 $B18 $B19 $B12
                      end
                      local.get $l1
                      i32.load offset=32
                      local.set $l2
                      local.get $l1
                      i32.load offset=36
                      local.set $l5
                      local.get $l1
                      i32.load offset=88
                      i32.const 6
                      i32.add
                      i32.load8_u
                      local.set $l4
                      local.get $l4
                      i32.const 16
                      i32.shl
                      local.set $l3
                      i32.const 0
                      local.set $l6
                      local.get $l3
                      local.set $l4
                      local.get $l6
                      local.get $l2
                      i32.or
                      local.set $l3
                      local.get $l1
                      local.tee $l2
                      local.get $l3
                      i32.store offset=32
                      local.get $l2
                      local.get $l4
                      local.get $l5
                      i32.or
                      i32.store offset=36
                    end
                    local.get $l1
                    i32.load offset=32
                    local.set $l4
                    local.get $l1
                    i32.load offset=36
                    local.set $l5
                    local.get $l1
                    i32.load offset=88
                    i32.const 5
                    i32.add
                    i32.load8_u
                    local.set $l3
                    local.get $l3
                    i32.const 8
                    i32.shl
                    local.set $l2
                    i32.const 0
                    local.get $l4
                    i32.or
                    local.set $l3
                    local.get $l1
                    local.tee $l4
                    local.get $l3
                    i32.store offset=32
                    local.get $l4
                    local.get $l2
                    local.get $l5
                    i32.or
                    i32.store offset=36
                  end
                  local.get $l1
                  i32.load offset=32
                  local.set $l3
                  local.get $l1
                  i32.load offset=36
                  local.set $l5
                  local.get $l1
                  i32.load offset=88
                  i32.const 4
                  i32.add
                  i32.load8_u
                  local.set $l2
                  local.get $l2
                  local.set $l4
                  i32.const 0
                  local.set $l6
                  local.get $l4
                  local.set $l2
                  local.get $l3
                  local.get $l6
                  i32.or
                  local.set $l4
                  local.get $l1
                  local.tee $l3
                  local.get $l4
                  i32.store offset=32
                  local.get $l3
                  local.get $l2
                  local.get $l5
                  i32.or
                  i32.store offset=36
                end
                local.get $l1
                i32.load offset=32
                local.set $l2
                local.get $l1
                i32.load offset=36
                local.set $l5
                local.get $l1
                i32.load offset=88
                i32.const 3
                i32.add
                i32.load8_u
                local.set $l4
                local.get $l4
                i32.const 8
                i32.shr_u
                local.set $l3
                local.get $l4
                i32.const 24
                i32.shl
                local.set $l6
                local.get $l3
                local.set $l4
                local.get $l6
                local.get $l2
                i32.or
                local.set $l3
                local.get $l1
                local.tee $l2
                local.get $l3
                i32.store offset=32
                local.get $l2
                local.get $l4
                local.get $l5
                i32.or
                i32.store offset=36
              end
              local.get $l1
              i32.load offset=32
              local.set $l4
              local.get $l1
              i32.load offset=36
              local.set $l5
              local.get $l1
              i32.load offset=88
              i32.const 2
              i32.add
              i32.load8_u
              local.set $l3
              local.get $l3
              i32.const 16
              i32.shr_u
              local.set $l2
              local.get $l3
              i32.const 16
              i32.shl
              local.get $l4
              i32.or
              local.set $l3
              local.get $l1
              local.tee $l4
              local.get $l3
              i32.store offset=32
              local.get $l4
              local.get $l2
              local.get $l5
              i32.or
              i32.store offset=36
            end
            local.get $l1
            i32.load offset=32
            local.set $l3
            local.get $l1
            i32.load offset=36
            local.set $l5
            local.get $l1
            i32.load offset=88
            i32.const 1
            i32.add
            i32.load8_u
            local.set $l2
            local.get $l2
            i32.const 24
            i32.shr_u
            local.set $l4
            local.get $l2
            i32.const 8
            i32.shl
            local.set $l6
            local.get $l4
            local.set $l2
            local.get $l3
            local.get $l6
            i32.or
            local.set $l4
            local.get $l1
            local.tee $l3
            local.get $l4
            i32.store offset=32
            local.get $l3
            local.get $l2
            local.get $l5
            i32.or
            i32.store offset=36
          end
          local.get $l1
          i32.load offset=88
          i32.load8_u
          local.set $l2
          local.get $l1
          i32.load offset=36
          local.set $l3
          local.get $l1
          i32.load offset=32
          local.get $l2
          i32.or
          local.set $l2
          local.get $l1
          local.get $l2
          i32.store offset=32
          local.get $l1
          local.get $l3
          i32.store offset=36
        end
        local.get $l1
        i32.load offset=32
        local.set $l2
        local.get $l1
        i32.load offset=36
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=40
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l4
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l3
        local.get $l1
        i32.load offset=60
        local.set $l4
        local.get $l1
        i32.load offset=64
        local.set $l6
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l2
        local.get $l4
        i32.add
        local.set $l5
        local.get $l3
        local.get $l6
        local.tee $l7
        i32.add
        local.tee $l6
        local.get $l7
        i32.lt_u
        if $I20 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        local.set $l5
        local.get $l1
        local.tee $l3
        local.get $l6
        i32.store offset=64
        local.get $l3
        local.get $l5
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l5
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l1
        i32.load offset=56
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l5
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l3
        local.get $l1
        i32.load offset=48
        local.set $l5
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l3
        local.get $l4
        i32.add
        local.set $l6
        local.get $l2
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l2
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=48
        local.get $l1
        local.get $l2
        local.get $l7
        i32.lt_u
        if $I21 (result i32)
          local.get $l6
          i32.const 1
          i32.add
        else
          local.get $l6
        end
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l6
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l1
        i32.load offset=64
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=68
        i32.add
        local.set $l2
        local.get $l4
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l4
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=64
        local.get $l1
        local.get $l4
        local.get $l7
        i32.lt_u
        if $I22 (result i32)
          local.get $l2
          i32.const 1
          i32.add
        else
          local.get $l2
        end
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l4
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l6
        local.get $l4
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=40
        local.get $l1
        local.get $l2
        local.get $l6
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l6
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l1
        i32.load offset=52
        local.set $l5
        local.get $l5
        local.get $l6
        i32.add
        local.set $l4
        local.get $l2
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l3
        local.get $l7
        i32.lt_u
        if $I23 (result i32)
          local.get $l4
          i32.const 1
          i32.add
        else
          local.get $l4
        end
        local.set $l4
        local.get $l1
        local.tee $l2
        local.get $l3
        i32.store offset=48
        local.get $l2
        local.get $l4
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l3
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=56
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=68
        i32.add
        local.set $l3
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l5
        local.get $l7
        i32.lt_u
        if $I24 (result i32)
          local.get $l3
          i32.const 1
          i32.add
        else
          local.get $l3
        end
        local.set $l3
        local.get $l1
        local.tee $l4
        local.get $l5
        i32.store offset=64
        local.get $l4
        local.get $l3
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l3
        local.get $l1
        i32.load offset=60
        local.set $l4
        local.get $l1
        i32.load offset=56
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l4
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=48
        local.set $l6
        local.get $l1
        i32.load offset=52
        local.set $l2
        local.get $l2
        local.get $l4
        i32.add
        local.set $l5
        local.get $l3
        local.get $l6
        local.tee $l7
        i32.add
        local.tee $l6
        local.get $l7
        i32.lt_u
        if $I25 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        local.set $l5
        local.get $l1
        local.tee $l3
        local.get $l6
        i32.store offset=48
        local.get $l3
        local.get $l5
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l5
        local.get $l1
        i32.load offset=44
        local.set $l3
        local.get $l1
        i32.load offset=40
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l5
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l3
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l1
        i32.load offset=68
        local.set $l4
        local.get $l3
        local.get $l4
        i32.add
        local.set $l6
        local.get $l2
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l2
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=64
        local.get $l1
        local.get $l2
        local.get $l7
        i32.lt_u
        if $I26 (result i32)
          local.get $l6
          i32.const 1
          i32.add
        else
          local.get $l6
        end
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l6
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l5
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=52
        i32.add
        local.set $l2
        local.get $l4
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l4
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=48
        local.get $l1
        local.get $l4
        local.get $l7
        i32.lt_u
        if $I27 (result i32)
          local.get $l2
          i32.const 1
          i32.add
        else
          local.get $l2
        end
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l4
        local.get $l1
        i32.load offset=52
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l6
        local.get $l4
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=56
        local.get $l1
        local.get $l2
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=32
        local.set $l2
        local.get $l1
        i32.load offset=36
        local.set $l6
        local.get $l1
        i32.load offset=68
        local.set $l5
        local.get $l1
        i32.load offset=64
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=68
        local.get $l1
        i32.load offset=52
        local.set $l2
        local.get $l1
        i32.load offset=48
        i32.const 255
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=48
        local.get $l1
        local.get $l2
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l5
        local.get $l1
        i32.load offset=64
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=68
        i32.add
        local.set $l4
        local.get $l2
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l3
        local.get $l7
        i32.lt_u
        if $I28 (result i32)
          local.get $l4
          i32.const 1
          i32.add
        else
          local.get $l4
        end
        local.set $l4
        local.get $l1
        local.tee $l2
        local.get $l3
        i32.store offset=64
        local.get $l2
        local.get $l4
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l3
        local.get $l1
        i32.load offset=68
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l3
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=56
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l2
        local.get $l1
        i32.load offset=48
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=52
        i32.add
        local.set $l3
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l6
        local.get $l7
        i32.lt_u
        if $I29 (result i32)
          local.get $l3
          i32.const 1
          i32.add
        else
          local.get $l3
        end
        local.set $l3
        local.get $l1
        local.tee $l4
        local.get $l6
        i32.store offset=48
        local.get $l4
        local.get $l3
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=40
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l4
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l2
        local.get $l4
        i32.add
        local.set $l6
        local.get $l3
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l5
        local.get $l7
        i32.lt_u
        if $I30 (result i32)
          local.get $l6
          i32.const 1
          i32.add
        else
          local.get $l6
        end
        local.set $l6
        local.get $l1
        local.tee $l3
        local.get $l5
        i32.store offset=64
        local.get $l3
        local.get $l6
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l6
        local.get $l1
        i32.load offset=44
        local.set $l3
        local.get $l1
        i32.load offset=40
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l6
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l1
        i32.load offset=48
        local.set $l6
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l3
        local.get $l4
        i32.add
        local.set $l5
        local.get $l2
        local.get $l6
        local.tee $l7
        i32.add
        local.tee $l2
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=48
        local.get $l1
        local.get $l2
        local.get $l7
        i32.lt_u
        if $I31 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l5
        local.get $l1
        i32.load offset=60
        local.set $l6
        local.get $l2
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l6
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l1
        i32.load offset=68
        local.set $l3
        local.get $l3
        local.get $l6
        i32.add
        local.set $l2
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l4
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=64
        local.get $l1
        local.get $l4
        local.get $l7
        i32.lt_u
        if $I32 (result i32)
          local.get $l2
          i32.const 1
          i32.add
        else
          local.get $l2
        end
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l4
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l5
        local.get $l4
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=56
        local.get $l1
        local.get $l2
        local.get $l5
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=52
        i32.add
        local.set $l4
        local.get $l2
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l3
        local.get $l7
        i32.lt_u
        if $I33 (result i32)
          local.get $l4
          i32.const 1
          i32.add
        else
          local.get $l4
        end
        local.set $l4
        local.get $l1
        local.tee $l2
        local.get $l3
        i32.store offset=48
        local.get $l2
        local.get $l4
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l2
        local.get $l3
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=40
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l2
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=68
        i32.add
        local.set $l3
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l6
        local.get $l7
        i32.lt_u
        if $I34 (result i32)
          local.get $l3
          i32.const 1
          i32.add
        else
          local.get $l3
        end
        local.set $l3
        local.get $l1
        local.tee $l4
        local.get $l6
        i32.store offset=64
        local.get $l4
        local.get $l3
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=40
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l3
        local.get $l4
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l3
        local.get $l1
        i32.load offset=60
        local.set $l4
        local.get $l1
        i32.load offset=48
        local.set $l5
        local.get $l1
        i32.load offset=52
        local.set $l2
        local.get $l2
        local.get $l4
        i32.add
        local.set $l6
        local.get $l3
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l5
        local.get $l7
        i32.lt_u
        if $I35 (result i32)
          local.get $l6
          i32.const 1
          i32.add
        else
          local.get $l6
        end
        local.set $l6
        local.get $l1
        local.tee $l3
        local.get $l5
        i32.store offset=48
        local.get $l3
        local.get $l6
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l6
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l1
        i32.load offset=56
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l1
        i32.load offset=64
        local.set $l6
        local.get $l1
        i32.load offset=68
        local.set $l4
        local.get $l3
        local.get $l4
        i32.add
        local.set $l5
        local.get $l2
        local.get $l6
        local.tee $l7
        i32.add
        local.tee $l2
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=64
        local.get $l1
        local.get $l2
        local.get $l7
        i32.lt_u
        if $I36 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l5
        local.get $l1
        i32.load offset=60
        local.set $l6
        local.get $l2
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l6
        local.get $l1
        i32.load offset=48
        local.set $l5
        local.get $l1
        i32.load offset=52
        local.set $l3
        local.get $l3
        local.get $l6
        i32.add
        local.set $l2
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l4
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=48
        local.get $l1
        local.get $l4
        local.get $l7
        i32.lt_u
        if $I37 (result i32)
          local.get $l2
          i32.const 1
          i32.add
        else
          local.get $l2
        end
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l4
        local.get $l1
        i32.load offset=52
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l4
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=40
        local.get $l1
        local.get $l2
        local.get $l5
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l1
        i32.load offset=64
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=68
        i32.add
        local.set $l4
        local.get $l2
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l3
        local.get $l7
        i32.lt_u
        if $I38 (result i32)
          local.get $l4
          i32.const 1
          i32.add
        else
          local.get $l4
        end
        local.set $l4
        local.get $l1
        local.tee $l2
        local.get $l3
        i32.store offset=64
        local.get $l2
        local.get $l4
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l3
        local.get $l1
        i32.load offset=68
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l2
        local.get $l3
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=40
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l1
        i32.load offset=48
        local.set $l5
        local.get $l2
        local.get $l1
        i32.load offset=52
        i32.add
        local.set $l3
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l6
        local.get $l7
        i32.lt_u
        if $I39 (result i32)
          local.get $l3
          i32.const 1
          i32.add
        else
          local.get $l3
        end
        local.set $l3
        local.get $l1
        local.tee $l4
        local.get $l6
        i32.store offset=48
        local.get $l4
        local.get $l3
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l3
        local.get $l1
        i32.load offset=60
        local.set $l4
        local.get $l1
        i32.load offset=56
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l4
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.set $l3
        local.get $l1
        i32.load offset=60
        local.set $l4
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l2
        local.get $l4
        i32.add
        local.set $l6
        local.get $l3
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l5
        local.get $l7
        i32.lt_u
        if $I40 (result i32)
          local.get $l6
          i32.const 1
          i32.add
        else
          local.get $l6
        end
        local.set $l6
        local.get $l1
        local.tee $l3
        local.get $l5
        i32.store offset=64
        local.get $l3
        local.get $l6
        i32.store offset=68
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 13
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.set $l2
        local.get $l1
        i32.load offset=68
        local.set $l6
        local.get $l1
        i32.load offset=60
        local.set $l3
        local.get $l1
        i32.load offset=56
        local.get $l2
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        local.get $l3
        local.get $l6
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=64
        local.get $l1
        i32.load offset=68
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=64
        local.get $l1
        global.get $g1
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l3
        local.get $l1
        i32.load offset=48
        local.set $l6
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l3
        local.get $l4
        i32.add
        local.set $l5
        local.get $l2
        local.get $l6
        local.tee $l7
        i32.add
        local.tee $l2
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=48
        local.get $l1
        local.get $l2
        local.get $l7
        i32.lt_u
        if $I41 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 16
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=48
        local.set $l2
        local.get $l1
        i32.load offset=52
        local.set $l5
        local.get $l1
        i32.load offset=44
        local.set $l6
        local.get $l2
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        local.get $l5
        local.get $l6
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=40
        local.set $l4
        local.get $l1
        i32.load offset=44
        local.set $l6
        local.get $l1
        i32.load offset=64
        local.set $l5
        local.get $l1
        i32.load offset=68
        local.set $l3
        local.get $l3
        local.get $l6
        i32.add
        local.set $l2
        local.get $l4
        local.get $l5
        local.tee $l7
        i32.add
        local.tee $l4
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=64
        local.get $l1
        local.get $l4
        local.get $l7
        i32.lt_u
        if $I42 (result i32)
          local.get $l2
          i32.const 1
          i32.add
        else
          local.get $l2
        end
        i32.store offset=68
        local.get $l1
        i32.load offset=40
        local.get $l1
        i32.load offset=44
        i32.const 21
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=40
        local.get $l1
        global.get $g1
        i32.store offset=44
        local.get $l1
        i32.load offset=64
        local.set $l4
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l1
        i32.load offset=44
        local.set $l5
        local.get $l4
        local.get $l1
        i32.load offset=40
        i32.xor
        local.set $l4
        local.get $l1
        local.get $l4
        i32.store offset=40
        local.get $l1
        local.get $l2
        local.get $l5
        i32.xor
        i32.store offset=44
        local.get $l1
        i32.load offset=56
        local.set $l2
        local.get $l1
        i32.load offset=60
        local.set $l5
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l5
        local.get $l1
        i32.load offset=52
        i32.add
        local.set $l4
        local.get $l2
        local.get $l3
        local.tee $l7
        i32.add
        local.tee $l3
        local.get $l7
        i32.lt_u
        if $I43 (result i32)
          local.get $l4
          i32.const 1
          i32.add
        else
          local.get $l4
        end
        local.set $l4
        local.get $l1
        local.tee $l2
        local.get $l3
        i32.store offset=48
        local.get $l2
        local.get $l4
        i32.store offset=52
        local.get $l1
        i32.load offset=56
        local.get $l1
        i32.load offset=60
        i32.const 17
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=56
        local.get $l1
        global.get $g1
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.set $l3
        local.get $l1
        i32.load offset=52
        local.set $l4
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l3
        local.get $l1
        i32.load offset=56
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=56
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=60
        local.get $l1
        i32.load offset=48
        local.get $l1
        i32.load offset=52
        i32.const 32
        call $f1
        local.set $l2
        local.get $l1
        local.get $l2
        i32.store offset=48
        local.get $l1
        global.get $g1
        i32.store offset=52
        local.get $l1
        i32.load offset=40
        local.set $l3
        local.get $l1
        i32.load offset=44
        local.set $l4
        local.get $l1
        i32.load offset=48
        local.set $l6
        local.get $l1
        i32.load offset=52
        local.set $l5
        local.get $l1
        i32.load offset=64
        local.set $l7
        local.get $l1
        i32.load offset=68
        local.set $l2
        local.get $l1
        i32.load offset=56
        local.set $l9
        local.get $l2
        local.get $l1
        i32.load offset=60
        i32.xor
        local.set $l2
        local.get $l9
        local.get $l7
        i32.xor
        local.get $l6
        i32.xor
        local.set $l6
        local.get $l2
        local.get $l5
        i32.xor
        local.set $l2
        local.get $l3
        local.get $l6
        i32.xor
        local.set $l3
        local.get $l1
        local.get $l3
        i32.store offset=32
        local.get $l1
        local.get $l2
        local.get $l4
        i32.xor
        i32.store offset=36
        local.get $l1
        i32.load offset=36
        local.set $l5
        local.get $l1
        i32.load offset=32
        local.tee $l4
        drop
        global.get $g0
        i32.const 16
        i32.sub
        local.tee $l2
        local.get $l1
        i32.load offset=92
        i32.store offset=12
        local.get $l2
        local.get $l4
        i32.store
        local.get $l2
        local.get $l5
        i32.store offset=4
        local.get $l2
        local.tee $l4
        i32.load8_u
        local.get $l4
        i32.load8_u offset=1
        i32.const 8
        i32.shl
        i32.or
        local.get $l4
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        local.get $l4
        i32.load8_u offset=3
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.set $l3
        local.get $l4
        i32.load offset=12
        local.tee $l5
        local.get $l4
        i32.load8_u offset=4
        local.get $l4
        i32.load8_u offset=5
        i32.const 8
        i32.shl
        i32.or
        local.get $l4
        i32.load8_u offset=6
        i32.const 16
        i32.shl
        local.get $l4
        i32.load8_u offset=7
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.set $l2
        local.get $l3
        local.tee $l4
        i32.store8
        local.get $l5
        local.get $l4
        i32.const 8
        i32.shr_u
        i32.store8 offset=1
        local.get $l5
        local.get $l4
        i32.const 16
        i32.shr_u
        i32.store8 offset=2
        local.get $l5
        local.get $l4
        i32.const 24
        i32.shr_u
        i32.store8 offset=3
        local.get $l5
        local.get $l2
        i32.store8 offset=4
        local.get $l5
        local.get $l2
        i32.const 8
        i32.shr_u
        i32.store8 offset=5
        local.get $l5
        local.get $l2
        i32.const 16
        i32.shr_u
        i32.store8 offset=6
        local.get $l5
        local.get $l2
        i32.const 24
        i32.shr_u
        i32.store8 offset=7
        local.get $l1
        i32.const 96
        i32.add
        global.set $g0
        local.get $p0
        local.get $l10
        i32.const 1
        i32.add
        local.tee $l10
        i32.ne
        br_if $L1
        br $B0
      end
      unreachable
    end
    local.get $l8
    i32.const 16
    i32.add
    global.set $g0
    i32.const 1234567789
    return)
  (func $stackSave (type $t1) (result i32)
    global.get $g0
    return)
  (func $stackRestore (type $t3) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $stackAlloc (type $t0) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0
    return)
  (func $__errno_location (type $t1) (result i32)
    i32.const 272
    return)
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4384))
  (global $g1 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func $__errno_location))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (data $d0 (i32.const 257) "\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f"))
