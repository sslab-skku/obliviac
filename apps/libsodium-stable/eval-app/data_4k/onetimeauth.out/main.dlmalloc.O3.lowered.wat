(module
  (type $t0 (func (param i32 i32 i32 i32 i32) (result i32)))
  (type $t1 (func (param i32 i32) (result i32)))
  (type $t2 (func (param i32 i32 i32 i32) (result i32)))
  (type $t3 (func (param i32 i32)))
  (type $t4 (func (param i32 i32 i32 i32)))
  (type $t5 (func (param i32) (result i32)))
  (type $t6 (func (result i32)))
  (type $t7 (func (param i32)))
  (func $f0 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32)
    global.get $g0
    local.tee $l5
    local.set $l6
    local.get $l5
    i32.const 128
    i32.sub
    i32.const -64
    i32.and
    local.tee $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=124
    local.get $l5
    local.get $p1
    i32.store offset=120
    local.get $l5
    local.get $p2
    i32.store offset=112
    local.get $l5
    local.get $p3
    i32.store offset=116
    local.get $l5
    local.get $p4
    i32.store offset=108
    local.get $l5
    local.get $l5
    i32.load offset=108
    call $f1
    local.get $l5
    local.get $l5
    i32.load offset=120
    local.get $l5
    i32.load offset=112
    local.get $l5
    i32.load offset=116
    call $f2
    local.get $l5
    local.get $l5
    i32.load offset=124
    call $f3
    local.get $l6
    global.set $g0
    i32.const 0
    return)
  (func $f1 (type $t3) (param $p0 i32) (param $p1 i32)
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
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
    call $f8
    local.set $p0
    local.get $l2
    i32.load offset=12
    i32.const 52
    i32.add
    local.get $p0
    i32.store
    local.get $l2
    i32.load offset=12
    local.tee $p0
    i32.const 0
    i32.store offset=56
    local.get $p0
    i32.const 0
    i32.store offset=60
    local.get $l2
    i32.load offset=12
    i32.const 0
    i32.store8 offset=80
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0)
  (func $f2 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32)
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
    i32.store offset=32
    local.get $l4
    local.get $p3
    i32.store offset=36
    block $B0
      block $B1
        local.get $l4
        i32.load offset=44
        local.tee $p0
        i32.load offset=56
        local.set $p2
        local.get $p0
        i32.load offset=60
        local.set $p1
        local.get $p2
        local.get $p1
        i32.or
        if $I2 (result i32)
          local.get $l4
          i32.load offset=44
          local.tee $p2
          i32.load offset=56
          local.set $p1
          local.get $p2
          i32.load offset=60
          local.set $p0
          local.get $l4
          i32.const 16
          local.get $p1
          local.tee $p3
          i32.sub
          i32.store offset=16
          local.get $l4
          i32.const 0
          local.get $p3
          i32.const 16
          i32.gt_u
          local.get $p0
          i32.add
          i32.sub
          i32.store offset=20
          local.get $l4
          i32.load offset=16
          local.set $p0
          local.get $l4
          i32.load offset=20
          local.set $l5
          local.get $l4
          i32.load offset=32
          local.set $p1
          local.get $l5
          local.get $l4
          i32.load offset=36
          local.tee $p2
          i32.eq
          local.get $p1
          local.get $p0
          i32.lt_u
          i32.and
          local.get $p2
          local.get $l5
          i32.lt_u
          i32.or
          if $I3
            local.get $l4
            i32.load offset=32
            local.set $p0
            local.get $l4
            local.get $l4
            i32.load offset=36
            local.set $l5
            local.get $p0
            i32.store offset=16
            local.get $l4
            local.get $l5
            i32.store offset=20
          end
          local.get $l4
          i32.const 0
          i32.store offset=24
          local.get $l4
          i32.const 0
          i32.store offset=28
          loop $L4
            local.get $l4
            i32.load offset=24
            local.set $p0
            local.get $l4
            i32.load offset=28
            local.set $l5
            local.get $l4
            i32.load offset=16
            local.set $p2
            local.get $l5
            local.get $l4
            i32.load offset=20
            local.tee $p1
            i32.eq
            local.get $p0
            local.get $p2
            i32.lt_u
            i32.and
            local.get $p1
            local.get $l5
            i32.gt_u
            i32.or
            if $I5
              local.get $l4
              i32.load offset=44
              local.tee $p2
              i32.load offset=56
              local.set $p0
              local.get $p2
              i32.load offset=60
              local.set $p3
              local.get $l4
              i32.load offset=24
              local.set $p1
              local.get $l4
              i32.load offset=28
              local.set $l5
              local.get $p3
              local.get $l5
              i32.add
              local.set $l6
              local.get $p0
              local.get $p1
              i32.add
              local.tee $p0
              local.set $p2
              local.get $p2
              local.get $l4
              i32.load offset=44
              i32.const -64
              i32.sub
              i32.add
              local.get $l4
              i32.load offset=28
              drop
              local.get $l4
              i32.load offset=24
              local.get $l4
              i32.load offset=40
              i32.add
              i32.load8_u
              i32.store8
              local.get $l4
              i32.load offset=24
              local.set $p1
              local.get $l4
              i32.load offset=28
              local.set $p0
              local.get $p1
              i32.const 1
              i32.add
              local.tee $l5
              drop
              local.get $l4
              local.get $l5
              i32.store offset=24
              local.get $l4
              local.get $l5
              if $I6 (result i32)
                local.get $p0
              else
                local.get $p0
                i32.const 1
                i32.add
              end
              i32.store offset=28
              br $L4
            end
          end
          local.get $l4
          i32.load offset=32
          local.set $p1
          local.get $l4
          i32.load offset=36
          local.set $p0
          local.get $l4
          i32.load offset=20
          local.set $p3
          local.get $p1
          local.tee $l6
          local.get $l4
          i32.load offset=16
          local.tee $p1
          i32.sub
          local.set $p2
          local.get $p0
          local.get $p1
          local.get $l6
          i32.gt_u
          local.get $p3
          i32.add
          i32.sub
          local.set $l5
          local.get $l4
          local.get $p2
          i32.store offset=32
          local.get $l4
          local.get $l5
          i32.store offset=36
          local.get $l4
          local.get $l4
          i32.load offset=20
          drop
          local.get $l4
          i32.load offset=16
          local.get $l4
          i32.load offset=40
          i32.add
          i32.store offset=40
          local.get $l4
          i32.load offset=44
          local.set $p0
          local.get $l4
          i32.load offset=16
          local.set $p3
          local.get $l4
          i32.load offset=20
          local.set $l6
          local.get $p0
          i32.load offset=56
          local.set $p1
          local.get $p0
          i32.load offset=60
          local.set $l5
          local.get $l5
          local.get $l6
          i32.add
          local.set $p2
          local.get $p3
          local.get $p1
          i32.add
          local.tee $p3
          local.get $p1
          i32.lt_u
          if $I7 (result i32)
            local.get $p2
            i32.const 1
            i32.add
          else
            local.get $p2
          end
          local.set $p2
          local.get $p0
          local.get $p3
          i32.store offset=56
          local.get $p0
          local.get $p2
          i32.store offset=60
          local.get $l4
          i32.load offset=44
          local.tee $l6
          i32.load offset=56
          local.set $p1
          local.get $l6
          i32.load offset=60
          local.set $p0
          local.get $p1
          local.set $l6
          local.get $p0
          i32.eqz
          local.get $l6
          i32.const 16
          i32.lt_u
          i32.and
          br_if $B0
          local.get $l4
          i32.load offset=44
          local.get $l4
          i32.load offset=44
          i32.const -64
          i32.sub
          i32.const 16
          i32.const 0
          call $f9
          local.get $l4
          i32.load offset=44
          local.tee $p0
          i32.const 0
          i32.store offset=56
          local.get $p0
          i32.const 0
          i32.store offset=60
          i32.const 0
        else
          local.get $l6
        end
        drop
      end
      local.get $l4
      i32.load offset=32
      local.set $p1
      local.get $l4
      i32.load offset=36
      local.tee $p0
      i32.eqz
      local.get $p1
      i32.const 16
      i32.ge_u
      i32.and
      local.get $p0
      i32.or
      if $I8
        local.get $l4
        i32.load offset=36
        local.set $p0
        local.get $l4
        i32.load offset=32
        i32.const -16
        i32.and
        local.set $p1
        local.get $l4
        local.get $p1
        i32.store offset=8
        local.get $l4
        local.get $p0
        i32.store offset=12
        local.get $l4
        i32.load offset=44
        local.get $l4
        i32.load offset=40
        local.get $l4
        i32.load offset=8
        local.get $l4
        i32.load offset=12
        call $f9
        local.get $l4
        local.get $l4
        i32.load offset=12
        drop
        local.get $l4
        i32.load offset=8
        local.get $l4
        i32.load offset=40
        i32.add
        i32.store offset=40
        local.get $l4
        i32.load offset=32
        local.set $p0
        local.get $l4
        i32.load offset=36
        local.set $p1
        local.get $l4
        i32.load offset=12
        local.set $p2
        local.get $p0
        local.get $l4
        i32.load offset=8
        local.tee $l6
        i32.sub
        local.set $l5
        local.get $p1
        local.get $p0
        local.get $l6
        i32.lt_u
        local.get $p2
        i32.add
        i32.sub
        local.set $p3
        local.get $l4
        local.get $l5
        i32.store offset=32
        local.get $l4
        local.get $p3
        i32.store offset=36
      end
      local.get $l4
      i32.load offset=32
      local.get $l4
      i32.load offset=36
      i32.or
      i32.eqz
      br_if $B0
      local.get $l4
      i32.const 0
      i32.store offset=24
      local.get $l4
      i32.const 0
      i32.store offset=28
      loop $L9
        local.get $l4
        i32.load offset=24
        local.set $p1
        local.get $l4
        i32.load offset=28
        local.set $p0
        local.get $l4
        i32.load offset=32
        local.set $p2
        local.get $p0
        local.get $l4
        i32.load offset=36
        local.tee $p3
        i32.eq
        local.get $p1
        local.get $p2
        i32.lt_u
        i32.and
        local.get $p0
        local.get $p3
        i32.lt_u
        i32.or
        if $I10
          local.get $l4
          i32.load offset=44
          local.tee $l6
          i32.load offset=56
          local.set $p2
          local.get $l6
          i32.load offset=60
          local.set $p1
          local.get $l4
          i32.load offset=24
          local.set $p3
          local.get $l4
          i32.load offset=28
          local.set $p0
          local.get $p0
          local.get $p1
          i32.add
          local.set $l5
          local.get $p2
          local.get $p3
          i32.add
          local.tee $p2
          local.set $p0
          local.get $p0
          local.get $l4
          i32.load offset=44
          i32.const -64
          i32.sub
          i32.add
          local.get $l4
          i32.load offset=28
          drop
          local.get $l4
          i32.load offset=24
          local.get $l4
          i32.load offset=40
          i32.add
          i32.load8_u
          i32.store8
          local.get $l4
          i32.load offset=24
          local.set $p0
          local.get $l4
          i32.load offset=28
          local.tee $l5
          local.set $p2
          local.get $p0
          i32.const 1
          i32.add
          local.tee $p0
          drop
          local.get $l4
          local.get $p0
          i32.store offset=24
          local.get $l4
          local.get $p0
          if $I11 (result i32)
            local.get $p2
          else
            local.get $l5
            i32.const 1
            i32.add
          end
          i32.store offset=28
          br $L9
        end
      end
      local.get $l4
      i32.load offset=44
      local.tee $p0
      local.set $l5
      local.get $l4
      i32.load offset=32
      local.set $p1
      local.get $l4
      i32.load offset=36
      local.set $p2
      local.get $p0
      i32.load offset=56
      local.set $p3
      local.get $p2
      local.get $l5
      i32.load offset=60
      i32.add
      local.set $p0
      local.get $p1
      local.get $p3
      i32.add
      local.tee $l6
      local.set $p1
      local.get $l5
      local.get $p1
      i32.store offset=56
      local.get $l5
      local.get $p3
      local.get $l6
      i32.gt_u
      if $I12 (result i32)
        local.get $p0
        i32.const 1
        i32.add
      else
        local.get $p0
      end
      i32.store offset=60
    end
    local.get $l4
    i32.const 48
    i32.add
    global.set $g0)
  (func $f3 (type $t3) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32)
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
    local.tee $l5
    i32.load offset=56
    local.set $p0
    local.get $l5
    i32.load offset=60
    local.set $l4
    local.get $p0
    local.get $l4
    i32.or
    if $I0 (result i32)
      local.get $l2
      i32.load offset=76
      local.tee $p0
      i32.load offset=56
      local.set $p1
      local.get $l2
      local.get $p0
      i32.load offset=60
      local.set $l4
      local.get $p1
      i32.store
      local.get $l2
      local.get $l4
      i32.store offset=4
      local.get $l2
      i32.load offset=76
      i32.const -64
      i32.sub
      local.set $p0
      local.get $l2
      i32.load
      local.tee $p1
      local.set $l3
      local.get $l2
      i32.load offset=4
      local.tee $l5
      local.set $l6
      local.get $l3
      i32.const 1
      i32.add
      local.set $l3
      local.get $l2
      local.get $l3
      i32.store
      local.get $l2
      local.get $l3
      if $I1 (result i32)
        local.get $l6
      else
        local.get $l5
        i32.const 1
        i32.add
      end
      i32.store offset=4
      local.get $p1
      local.get $p0
      i32.add
      i32.const 1
      i32.store8
      loop $L2
        local.get $l2
        i32.load
        local.set $l5
        local.get $l2
        i32.load offset=4
        i32.eqz
        local.get $l5
        i32.const 16
        i32.lt_u
        i32.and
        if $I3
          local.get $l2
          i32.load offset=4
          drop
          local.get $l2
          i32.load
          local.get $l2
          i32.load offset=76
          i32.const -64
          i32.sub
          i32.add
          i32.const 0
          i32.store8
          local.get $l2
          i32.load
          local.set $p0
          local.get $l2
          i32.load offset=4
          local.set $l3
          local.get $p0
          i32.const 1
          i32.add
          local.tee $l4
          drop
          local.get $l2
          local.get $l4
          i32.store
          local.get $l2
          local.get $l4
          if $I4 (result i32)
            local.get $l3
          else
            local.get $l3
            i32.const 1
            i32.add
          end
          i32.store offset=4
          br $L2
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
      i32.const 16
      i32.const 0
      call $f9
      i32.const 0
    else
      local.get $l3
    end
    drop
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
    i32.load offset=68
    local.set $p0
    local.get $l2
    i32.load offset=76
    i32.const 40
    i32.add
    i32.load
    local.set $p1
    i32.const 0
    local.set $l4
    local.get $p0
    local.get $p1
    local.tee $l6
    i32.add
    local.tee $p0
    local.get $l6
    i32.lt_u
    if $I5 (result i32)
      i32.const 1
    else
      local.get $l4
    end
    local.set $l4
    local.get $l2
    local.tee $l5
    local.get $p0
    i32.store offset=16
    local.get $l5
    local.get $l4
    i32.store offset=20
    local.get $l2
    local.get $l2
    i32.load offset=20
    drop
    local.get $l2
    i32.load offset=16
    i32.store offset=68
    local.get $l2
    i32.load offset=64
    local.set $p1
    local.get $l2
    i32.load offset=76
    i32.const 44
    i32.add
    i32.load
    local.set $l3
    i32.const 0
    local.set $p0
    local.get $p1
    local.get $l3
    local.tee $l6
    i32.add
    local.tee $p1
    local.get $l6
    i32.lt_u
    if $I6 (result i32)
      i32.const 1
    else
      local.get $p0
    end
    local.set $p0
    local.get $p1
    local.set $l4
    local.get $p0
    local.set $p1
    local.get $l2
    i32.load offset=20
    local.set $l3
    local.get $l2
    i32.load offset=16
    local.set $l5
    i32.const 0
    local.set $p0
    local.get $l3
    local.set $l3
    local.get $p0
    local.get $p1
    i32.add
    local.set $p1
    local.get $l4
    local.get $l3
    local.tee $l6
    i32.add
    local.tee $l4
    local.get $l6
    i32.lt_u
    if $I7 (result i32)
      local.get $p1
      i32.const 1
      i32.add
    else
      local.get $p1
    end
    local.set $p1
    local.get $l2
    local.tee $l3
    local.get $l4
    i32.store offset=16
    local.get $l3
    local.get $p1
    i32.store offset=20
    local.get $l2
    local.get $l2
    i32.load offset=20
    drop
    local.get $l2
    i32.load offset=16
    i32.store offset=64
    local.get $l2
    i32.load offset=60
    local.set $p0
    local.get $l2
    i32.load offset=76
    i32.const 48
    i32.add
    i32.load
    local.set $p1
    i32.const 0
    local.set $l4
    local.get $p0
    local.get $p1
    local.tee $l6
    i32.add
    local.tee $l5
    local.get $l6
    i32.lt_u
    if $I8 (result i32)
      i32.const 1
    else
      local.get $l4
    end
    local.set $l4
    local.get $l5
    local.set $l6
    local.get $l4
    local.set $p1
    local.get $l2
    i32.load offset=20
    local.set $p0
    local.get $l2
    i32.load offset=16
    local.set $l3
    i32.const 0
    local.set $l4
    local.get $p0
    local.set $p0
    local.get $l4
    local.set $l3
    local.get $p1
    local.get $l3
    i32.add
    local.set $l5
    local.get $l6
    local.get $p0
    local.tee $l6
    i32.add
    local.tee $p1
    local.get $l6
    i32.lt_u
    if $I9 (result i32)
      local.get $l5
      i32.const 1
      i32.add
    else
      local.get $l5
    end
    local.set $l5
    local.get $l2
    local.tee $p0
    local.get $p1
    i32.store offset=16
    local.get $p0
    local.get $l5
    i32.store offset=20
    local.get $l2
    local.get $l2
    i32.load offset=20
    drop
    local.get $l2
    i32.load offset=16
    i32.store offset=60
    local.get $l2
    i32.load offset=56
    local.set $p0
    local.get $l2
    i32.load offset=76
    i32.const 52
    i32.add
    i32.load
    local.set $l3
    i32.const 0
    local.set $p1
    local.get $p0
    local.get $l3
    local.tee $l6
    i32.add
    local.tee $l3
    local.get $l6
    i32.lt_u
    if $I10 (result i32)
      i32.const 1
    else
      local.get $p1
    end
    local.set $p1
    local.get $l3
    local.set $l5
    local.get $p1
    local.set $l3
    local.get $l2
    i32.load offset=20
    local.set $l4
    local.get $l2
    i32.load offset=16
    local.set $p0
    i32.const 0
    local.set $p1
    local.get $l4
    local.set $l4
    local.get $p1
    local.set $p0
    local.get $p0
    local.get $l3
    i32.add
    local.set $l3
    local.get $l5
    local.get $l4
    local.tee $l6
    i32.add
    local.tee $l5
    local.get $l6
    i32.lt_u
    if $I11 (result i32)
      local.get $l3
      i32.const 1
      i32.add
    else
      local.get $l3
    end
    local.set $l3
    local.get $l2
    local.tee $l4
    local.get $l5
    i32.store offset=16
    local.get $l4
    local.get $l3
    i32.store offset=20
    local.get $l2
    local.get $l2
    i32.load offset=20
    drop
    local.get $l2
    i32.load offset=16
    i32.store offset=56
    local.get $l2
    i32.load offset=72
    local.get $l2
    i32.load offset=68
    call $f10
    local.get $l2
    i32.load offset=72
    i32.const 4
    i32.add
    local.get $l2
    i32.load offset=64
    call $f10
    local.get $l2
    i32.load offset=72
    i32.const 8
    i32.add
    local.get $l2
    i32.load offset=60
    call $f10
    local.get $l2
    i32.load offset=72
    i32.const 12
    i32.add
    local.get $l2
    i32.load offset=56
    call $f10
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
    block $B12
      local.get $l4
      i32.load offset=8
      local.tee $p1
      i32.eqz
      br_if $B12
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
      br_if $B12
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
      br_if $B12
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
      br_if $B12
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
      br_if $B12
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
      br_if $B12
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
      br_if $B12
      local.get $p0
      local.get $l3
      i32.add
      local.set $p0
      loop $L13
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
        br_if $L13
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
  (func $f4 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32)
    global.get $g0
    i32.const 48
    i32.sub
    local.tee $l5
    global.set $g0
    local.get $l5
    local.get $p0
    i32.store offset=44
    local.get $l5
    local.get $p1
    i32.store offset=40
    local.get $l5
    local.get $p2
    i32.store offset=32
    local.get $l5
    local.get $p3
    i32.store offset=36
    local.get $l5
    local.get $p4
    i32.store offset=28
    local.get $l5
    local.get $l5
    i32.load offset=40
    local.get $l5
    i32.load offset=32
    local.get $l5
    i32.load offset=36
    local.get $l5
    i32.load offset=28
    call $f0
    drop
    local.get $l5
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
    local.get $l5
    i32.store offset=8
    local.get $p1
    i32.load offset=8
    local.set $p4
    global.get $g0
    i32.const 32
    i32.sub
    local.tee $p0
    local.get $p1
    i32.load offset=12
    i32.store offset=28
    local.get $p0
    local.get $p4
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
    local.get $l5
    i32.const 48
    i32.add
    global.set $g0
    local.get $p0
    return)
  (func $f5 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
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
    call $f1
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0
    return)
  (func $f6 (type $t2) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=12
    local.get $l4
    local.get $p1
    i32.store offset=8
    local.get $l4
    local.get $p2
    i32.store
    local.get $l4
    local.get $p3
    i32.store offset=4
    local.get $l4
    i32.load offset=12
    local.get $l4
    i32.load offset=8
    local.get $l4
    i32.load
    local.get $l4
    i32.load offset=4
    call $f2
    local.get $l4
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0
    return)
  (func $f7 (type $t1) (param $p0 i32) (param $p1 i32) (result i32)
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
    call $f3
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    i32.const 0
    return)
  (func $f8 (type $t5) (param $p0 i32) (result i32)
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
  (func $f9 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32)
    global.get $g0
    i32.const 128
    i32.sub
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
    i32.store offset=112
    local.get $l4
    local.get $p3
    i32.store offset=116
    local.get $l4
    i32.const 0
    i32.const 16777216
    local.get $l4
    i32.load offset=124
    i32.load8_u offset=80
    select
    i32.store offset=108
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.load
    i32.store offset=104
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 4
    i32.add
    i32.load
    i32.store offset=100
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 8
    i32.add
    i32.load
    i32.store offset=96
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 12
    i32.add
    i32.load
    i32.store offset=92
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 16
    i32.add
    i32.load
    i32.store offset=88
    local.get $l4
    local.get $l4
    i32.load offset=100
    i32.const 5
    i32.mul
    i32.store offset=84
    local.get $l4
    local.get $l4
    i32.load offset=96
    i32.const 5
    i32.mul
    i32.store offset=80
    local.get $l4
    local.get $l4
    i32.load offset=92
    i32.const 5
    i32.mul
    i32.store offset=76
    local.get $l4
    local.get $l4
    i32.load offset=88
    i32.const 5
    i32.mul
    i32.store offset=72
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 20
    i32.add
    i32.load
    i32.store offset=68
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 24
    i32.add
    i32.load
    i32.store offset=64
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 28
    i32.add
    i32.load
    i32.store offset=60
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 32
    i32.add
    i32.load
    i32.store offset=56
    local.get $l4
    local.get $l4
    i32.load offset=124
    i32.const 36
    i32.add
    i32.load
    i32.store offset=52
    loop $L0
      local.get $l4
      i32.load offset=112
      local.set $l5
      local.get $l4
      i32.load offset=116
      local.tee $p0
      i32.eqz
      local.get $l5
      i32.const 16
      i32.ge_u
      i32.and
      local.get $p0
      i32.or
      if $I1
        local.get $l4
        local.get $l4
        i32.load offset=120
        call $f8
        i32.const 67108863
        i32.and
        local.get $l4
        i32.load offset=68
        i32.add
        i32.store offset=68
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.const 3
        i32.add
        call $f8
        i32.const 2
        i32.shr_u
        i32.const 67108863
        i32.and
        local.get $l4
        i32.load offset=64
        i32.add
        i32.store offset=64
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.const 6
        i32.add
        call $f8
        i32.const 4
        i32.shr_u
        i32.const 67108863
        i32.and
        local.get $l4
        i32.load offset=60
        i32.add
        i32.store offset=60
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.const 9
        i32.add
        call $f8
        i32.const 6
        i32.shr_u
        local.get $l4
        i32.load offset=56
        i32.add
        i32.store offset=56
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.const 12
        i32.add
        call $f8
        i32.const 8
        i32.shr_u
        local.get $l4
        i32.load offset=108
        i32.or
        local.get $l4
        i32.load offset=52
        i32.add
        i32.store offset=52
        local.get $l4
        i32.load offset=68
        i32.const 0
        local.get $l4
        i32.load offset=104
        i32.const 0
        call $f18
        local.set $p0
        global.get $g3
        local.set $l5
        local.get $p0
        local.get $l4
        i32.load offset=64
        i32.const 0
        local.get $l4
        i32.load offset=72
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p2
        local.get $l5
        global.get $g3
        i32.add
        local.set $p1
        local.get $p2
        local.set $p0
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I2 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        local.set $p1
        local.get $p0
        local.get $l4
        i32.load offset=60
        i32.const 0
        local.get $l4
        i32.load offset=76
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p0
        local.get $p1
        global.get $g3
        i32.add
        local.set $p2
        local.get $p0
        local.set $p1
        local.get $p0
        local.get $l6
        i32.lt_u
        if $I3 (result i32)
          local.get $p2
          i32.const 1
          i32.add
        else
          local.get $p2
        end
        local.set $p2
        local.get $p1
        local.get $l4
        i32.load offset=56
        i32.const 0
        local.get $l4
        i32.load offset=80
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p3
        local.get $p2
        global.get $g3
        i32.add
        local.set $p0
        local.get $p3
        local.set $p2
        local.get $p3
        local.get $l6
        i32.lt_u
        if $I4 (result i32)
          local.get $p0
          i32.const 1
          i32.add
        else
          local.get $p0
        end
        local.set $p0
        local.get $l4
        i32.load offset=52
        i32.const 0
        local.get $l4
        i32.load offset=84
        i32.const 0
        call $f18
        local.set $l5
        global.get $g3
        local.set $p1
        local.get $p0
        local.get $p1
        i32.add
        local.set $p3
        local.get $p2
        local.get $l5
        local.tee $l6
        i32.add
        local.tee $l5
        local.set $p0
        local.get $l4
        local.tee $p2
        local.get $p0
        i32.store offset=40
        local.get $p2
        local.get $l5
        local.get $l6
        i32.lt_u
        if $I5 (result i32)
          local.get $p3
          i32.const 1
          i32.add
        else
          local.get $p3
        end
        i32.store offset=44
        local.get $l4
        i32.load offset=68
        i32.const 0
        local.get $l4
        i32.load offset=100
        i32.const 0
        call $f18
        local.set $p0
        global.get $g3
        local.set $p3
        local.get $l4
        i32.load offset=64
        i32.const 0
        local.get $l4
        i32.load offset=104
        i32.const 0
        call $f18
        local.set $p1
        global.get $g3
        local.set $p2
        local.get $p2
        local.get $p3
        i32.add
        local.set $l5
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $p1
        local.set $p0
        local.get $p1
        local.get $l6
        i32.lt_u
        if $I6 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        local.set $l5
        local.get $p0
        local.get $l4
        i32.load offset=60
        i32.const 0
        local.get $l4
        i32.load offset=72
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p2
        local.get $l5
        global.get $g3
        i32.add
        local.set $p1
        local.get $p2
        local.set $p0
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I7 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        local.set $p1
        local.get $p0
        local.get $l4
        i32.load offset=56
        i32.const 0
        local.get $l4
        i32.load offset=76
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p0
        local.get $p1
        global.get $g3
        i32.add
        local.set $p2
        local.get $p0
        local.set $p1
        local.get $p0
        local.get $l6
        i32.lt_u
        if $I8 (result i32)
          local.get $p2
          i32.const 1
          i32.add
        else
          local.get $p2
        end
        local.set $p2
        local.get $p1
        local.get $l4
        i32.load offset=52
        i32.const 0
        local.get $l4
        i32.load offset=80
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p3
        local.get $p2
        global.get $g3
        i32.add
        local.set $p0
        local.get $l4
        local.tee $p1
        local.get $p3
        i32.store offset=32
        local.get $p1
        local.get $p3
        local.get $l6
        i32.lt_u
        if $I9 (result i32)
          local.get $p0
          i32.const 1
          i32.add
        else
          local.get $p0
        end
        i32.store offset=36
        local.get $l4
        i32.load offset=68
        i32.const 0
        local.get $l4
        i32.load offset=96
        i32.const 0
        call $f18
        local.set $p2
        global.get $g3
        local.set $p0
        local.get $l4
        i32.load offset=64
        i32.const 0
        local.get $l4
        i32.load offset=100
        i32.const 0
        call $f18
        local.set $l5
        global.get $g3
        local.set $p1
        local.get $p0
        local.get $p1
        i32.add
        local.set $p3
        local.get $p2
        local.get $l5
        local.tee $l6
        i32.add
        local.tee $l5
        local.set $p0
        local.get $l5
        local.get $l6
        i32.lt_u
        if $I10 (result i32)
          local.get $p3
          i32.const 1
          i32.add
        else
          local.get $p3
        end
        local.set $p3
        local.get $l4
        i32.load offset=60
        i32.const 0
        local.get $l4
        i32.load offset=104
        i32.const 0
        call $f18
        local.set $p1
        global.get $g3
        local.set $p2
        local.get $p2
        local.get $p3
        i32.add
        local.set $l5
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $p1
        local.set $p0
        local.get $p1
        local.get $l6
        i32.lt_u
        if $I11 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        local.set $l5
        local.get $p0
        local.get $l4
        i32.load offset=56
        i32.const 0
        local.get $l4
        i32.load offset=72
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p2
        local.get $l5
        global.get $g3
        i32.add
        local.set $p1
        local.get $p2
        local.set $p0
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I12 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        local.set $p1
        local.get $p0
        local.get $l4
        i32.load offset=52
        i32.const 0
        local.get $l4
        i32.load offset=76
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p0
        local.get $p1
        global.get $g3
        i32.add
        local.set $p2
        local.get $l4
        local.tee $l5
        local.get $p0
        i32.store offset=24
        local.get $l5
        local.get $p0
        local.get $l6
        i32.lt_u
        if $I13 (result i32)
          local.get $p2
          i32.const 1
          i32.add
        else
          local.get $p2
        end
        i32.store offset=28
        local.get $l4
        i32.load offset=68
        i32.const 0
        local.get $l4
        i32.load offset=92
        i32.const 0
        call $f18
        local.set $p0
        global.get $g3
        local.set $p2
        local.get $p0
        local.get $l4
        i32.load offset=64
        i32.const 0
        local.get $l4
        i32.load offset=96
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p3
        local.get $p2
        global.get $g3
        i32.add
        local.set $p0
        local.get $p3
        local.set $p2
        local.get $p3
        local.get $l6
        i32.lt_u
        if $I14 (result i32)
          local.get $p0
          i32.const 1
          i32.add
        else
          local.get $p0
        end
        local.set $p0
        local.get $l4
        i32.load offset=60
        i32.const 0
        local.get $l4
        i32.load offset=100
        i32.const 0
        call $f18
        local.set $l5
        global.get $g3
        local.set $p1
        local.get $p0
        local.get $p1
        i32.add
        local.set $p3
        local.get $p2
        local.get $l5
        local.tee $l6
        i32.add
        local.tee $l5
        local.set $p0
        local.get $l5
        local.get $l6
        i32.lt_u
        if $I15 (result i32)
          local.get $p3
          i32.const 1
          i32.add
        else
          local.get $p3
        end
        local.set $p3
        local.get $l4
        i32.load offset=56
        i32.const 0
        local.get $l4
        i32.load offset=104
        i32.const 0
        call $f18
        local.set $p1
        global.get $g3
        local.set $p2
        local.get $p2
        local.get $p3
        i32.add
        local.set $l5
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $p1
        local.set $p0
        local.get $p1
        local.get $l6
        i32.lt_u
        if $I16 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        local.set $l5
        local.get $p0
        local.get $l4
        i32.load offset=52
        i32.const 0
        local.get $l4
        i32.load offset=72
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p2
        local.get $l5
        global.get $g3
        i32.add
        local.set $p1
        local.get $l4
        local.tee $p3
        local.get $p2
        i32.store offset=16
        local.get $p3
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I17 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        i32.store offset=20
        local.get $l4
        i32.load offset=68
        i32.const 0
        local.get $l4
        i32.load offset=88
        i32.const 0
        call $f18
        local.set $p0
        global.get $g3
        local.set $p1
        local.get $p0
        local.get $l4
        i32.load offset=64
        i32.const 0
        local.get $l4
        i32.load offset=92
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p0
        local.get $p1
        global.get $g3
        i32.add
        local.set $p2
        local.get $p0
        local.set $p1
        local.get $p0
        local.get $l6
        i32.lt_u
        if $I18 (result i32)
          local.get $p2
          i32.const 1
          i32.add
        else
          local.get $p2
        end
        local.set $p2
        local.get $p1
        local.get $l4
        i32.load offset=60
        i32.const 0
        local.get $l4
        i32.load offset=96
        i32.const 0
        call $f18
        local.tee $l6
        i32.add
        local.set $p3
        local.get $p2
        global.get $g3
        i32.add
        local.set $p0
        local.get $p3
        local.set $p2
        local.get $p3
        local.get $l6
        i32.lt_u
        if $I19 (result i32)
          local.get $p0
          i32.const 1
          i32.add
        else
          local.get $p0
        end
        local.set $p0
        local.get $l4
        i32.load offset=56
        i32.const 0
        local.get $l4
        i32.load offset=100
        i32.const 0
        call $f18
        local.set $l5
        global.get $g3
        local.set $p1
        local.get $p0
        local.get $p1
        i32.add
        local.set $p3
        local.get $p2
        local.get $l5
        local.tee $l6
        i32.add
        local.tee $l5
        local.set $p0
        local.get $l5
        local.get $l6
        i32.lt_u
        if $I20 (result i32)
          local.get $p3
          i32.const 1
          i32.add
        else
          local.get $p3
        end
        local.set $p3
        local.get $l4
        i32.load offset=52
        i32.const 0
        local.get $l4
        i32.load offset=104
        i32.const 0
        call $f18
        local.set $p1
        global.get $g3
        local.set $p2
        local.get $p2
        local.get $p3
        i32.add
        local.set $l5
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $p1
        local.set $p2
        local.get $l4
        local.tee $p0
        local.get $p2
        i32.store offset=8
        local.get $p0
        local.get $p1
        local.get $l6
        i32.lt_u
        if $I21 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        i32.store offset=12
        local.get $l4
        i32.load offset=44
        local.set $p0
        local.get $l4
        i32.load offset=40
        local.set $p3
        local.get $p0
        i32.const 26
        i32.shr_u
        local.set $l5
        local.get $p0
        i32.const 67108863
        i32.and
        i32.const 6
        i32.shl
        local.get $p3
        i32.const 26
        i32.shr_u
        i32.or
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=44
        drop
        local.get $l4
        i32.load offset=40
        i32.const 67108863
        i32.and
        i32.store offset=68
        local.get $l4
        i32.load offset=4
        local.set $p0
        local.get $l4
        i32.load offset=32
        local.set $p2
        local.get $l4
        i32.load offset=36
        local.set $p1
        local.get $p0
        local.get $p2
        local.tee $l6
        i32.add
        local.tee $p2
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=32
        local.get $l4
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I22 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        i32.store offset=36
        local.get $l4
        i32.load offset=36
        local.set $p0
        local.get $l4
        i32.load offset=32
        local.set $p3
        local.get $p0
        i32.const 26
        i32.shr_u
        local.set $p1
        local.get $p0
        i32.const 67108863
        i32.and
        i32.const 6
        i32.shl
        local.get $p3
        i32.const 26
        i32.shr_u
        i32.or
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=36
        drop
        local.get $l4
        i32.load offset=32
        i32.const 67108863
        i32.and
        i32.store offset=64
        local.get $l4
        i32.load offset=4
        local.set $p0
        local.get $l4
        i32.load offset=24
        local.set $p1
        local.get $l4
        i32.load offset=28
        local.set $p2
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $l5
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=24
        local.get $l4
        local.get $l5
        local.get $l6
        i32.lt_u
        if $I23 (result i32)
          local.get $p2
          i32.const 1
          i32.add
        else
          local.get $p2
        end
        i32.store offset=28
        local.get $l4
        i32.load offset=28
        local.set $p0
        local.get $l4
        i32.load offset=24
        local.set $p3
        local.get $p0
        i32.const 26
        i32.shr_u
        local.set $p2
        local.get $p0
        i32.const 67108863
        i32.and
        i32.const 6
        i32.shl
        local.get $p3
        i32.const 26
        i32.shr_u
        i32.or
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=28
        drop
        local.get $l4
        i32.load offset=24
        i32.const 67108863
        i32.and
        i32.store offset=60
        local.get $l4
        i32.load offset=4
        local.set $p0
        local.get $l4
        i32.load offset=16
        local.set $p1
        local.get $l4
        i32.load offset=20
        local.set $l5
        local.get $p0
        local.get $p1
        local.tee $l6
        i32.add
        local.tee $p1
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=16
        local.get $l4
        local.get $p1
        local.get $l6
        i32.lt_u
        if $I24 (result i32)
          local.get $l5
          i32.const 1
          i32.add
        else
          local.get $l5
        end
        i32.store offset=20
        local.get $l4
        i32.load offset=20
        local.set $p0
        local.get $l4
        i32.load offset=16
        local.set $p3
        local.get $p0
        i32.const 26
        i32.shr_u
        local.set $l5
        local.get $p0
        i32.const 67108863
        i32.and
        i32.const 6
        i32.shl
        local.get $p3
        i32.const 26
        i32.shr_u
        i32.or
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=20
        drop
        local.get $l4
        i32.load offset=16
        i32.const 67108863
        i32.and
        i32.store offset=56
        local.get $l4
        i32.load offset=4
        local.set $p0
        local.get $l4
        i32.load offset=8
        local.set $p2
        local.get $l4
        i32.load offset=12
        local.set $p1
        local.get $p0
        local.get $p2
        local.tee $l6
        i32.add
        local.tee $p2
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=8
        local.get $l4
        local.get $p2
        local.get $l6
        i32.lt_u
        if $I25 (result i32)
          local.get $p1
          i32.const 1
          i32.add
        else
          local.get $p1
        end
        i32.store offset=12
        local.get $l4
        i32.load offset=12
        local.set $p0
        local.get $l4
        i32.load offset=8
        local.set $p3
        local.get $p0
        i32.const 26
        i32.shr_u
        local.set $p1
        local.get $p0
        i32.const 67108863
        i32.and
        i32.const 6
        i32.shl
        local.get $p3
        i32.const 26
        i32.shr_u
        i32.or
        local.set $p0
        local.get $l4
        local.get $p0
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=12
        drop
        local.get $l4
        i32.load offset=8
        i32.const 67108863
        i32.and
        i32.store offset=52
        local.get $l4
        local.get $l4
        i32.load offset=68
        local.get $l4
        i32.load offset=4
        i32.const 5
        i32.mul
        i32.add
        i32.store offset=68
        local.get $l4
        local.get $l4
        i32.load offset=68
        i32.const 26
        i32.shr_u
        i32.store offset=4
        local.get $l4
        local.get $l4
        i32.load offset=68
        i32.const 67108863
        i32.and
        i32.store offset=68
        local.get $l4
        local.get $l4
        i32.load offset=4
        local.get $l4
        i32.load offset=64
        i32.add
        i32.store offset=64
        local.get $l4
        local.get $l4
        i32.load offset=120
        i32.const 16
        i32.add
        i32.store offset=120
        local.get $l4
        i32.load offset=112
        local.set $p0
        local.get $p0
        i32.const 16
        i32.sub
        local.set $l5
        local.get $l4
        i32.load offset=116
        local.get $p0
        i32.const 16
        i32.lt_u
        i32.sub
        local.set $p2
        local.get $l4
        local.get $l5
        i32.store offset=112
        local.get $l4
        local.get $p2
        i32.store offset=116
        br $L0
      end
    end
    local.get $l4
    i32.load offset=124
    i32.const 20
    i32.add
    local.get $l4
    i32.load offset=68
    i32.store
    local.get $l4
    i32.load offset=124
    i32.const 24
    i32.add
    local.get $l4
    i32.load offset=64
    i32.store
    local.get $l4
    i32.load offset=124
    i32.const 28
    i32.add
    local.get $l4
    i32.load offset=60
    i32.store
    local.get $l4
    i32.load offset=124
    i32.const 32
    i32.add
    local.get $l4
    i32.load offset=56
    i32.store
    local.get $l4
    i32.load offset=124
    i32.const 36
    i32.add
    local.get $l4
    i32.load offset=52
    i32.store
    local.get $l4
    i32.const 128
    i32.add
    global.set $g0)
  (func $f10 (type $t3) (param $p0 i32) (param $p1 i32)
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
  (func $f11 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i32) (local $l5 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l4
    global.set $g0
    local.get $l4
    local.get $p0
    i32.store offset=12
    local.get $l4
    local.get $p1
    i32.store offset=8
    local.get $l4
    local.get $p2
    i32.store
    local.get $l4
    local.get $p3
    i32.store offset=4
    local.get $l4
    i32.load offset=12
    local.set $p1
    local.get $l4
    i32.load offset=8
    local.set $l5
    local.get $l4
    i32.load
    local.set $p2
    local.get $l4
    i32.load offset=4
    local.set $p3
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $p0
    global.set $g0
    local.get $p0
    local.get $p1
    i32.store offset=12
    local.get $p0
    local.get $l5
    i32.store offset=8
    local.get $p0
    local.get $p2
    i32.store
    local.get $p0
    local.get $p3
    i32.store offset=4
    local.get $p0
    i32.load offset=12
    local.get $p0
    i32.load offset=8
    local.get $p0
    i32.load
    local.get $p0
    i32.load offset=4
    i32.const 452
    i32.load
    i32.load offset=12
    call_indirect $__indirect_function_table (type $t2)
    drop
    local.get $p0
    i32.const 16
    i32.add
    global.set $g0
    local.get $l4
    i32.const 16
    i32.add
    global.set $g0)
  (func $entry (type $t5) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32)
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
    i32.const 131
    i32.store offset=16
    local.get $l1
    i32.const 0
    i32.store offset=20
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
    i32.load offset=16
    local.set $l6
    local.get $l1
    i32.load offset=20
    local.set $l7
    local.get $l1
    i32.load offset=12
    local.set $l8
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
    local.get $l6
    i32.store offset=16
    local.get $l2
    local.get $l7
    i32.store offset=20
    local.get $l2
    local.get $l8
    i32.store offset=12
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
    i32.const 100
    i32.const 0
    call $f11
    local.get $p0
    i32.const 356
    i32.const 31
    i32.const 0
    call $f11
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
    i32.const 131
    i32.store offset=16
    local.get $l1
    i32.const 0
    i32.store offset=20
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
    i32.load offset=16
    local.set $l6
    local.get $l1
    i32.load offset=20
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
    local.get $l6
    i32.store offset=16
    local.get $l2
    local.get $l7
    i32.store offset=20
    local.get $l2
    local.get $l4
    i32.store offset=12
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
    local.get $p0
    i32.const 272
    i32.add
    global.set $g0
    i32.const -3
    i32.const 1234567789
    local.get $l5
    select
    return)
  (func $__errno_location (type $t6) (result i32)
    i32.const 456
    return)
  (func $stackSave (type $t6) (result i32)
    global.get $g0
    return)
  (func $stackRestore (type $t7) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $stackAlloc (type $t5) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0
    return)
  (func $f17 (type $t2) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    local.get $p2
    local.tee $l4
    i32.const 16
    i32.shr_u
    local.tee $l8
    local.get $p0
    local.tee $l5
    i32.const 16
    i32.shr_u
    local.tee $l9
    i32.mul
    local.set $l7
    local.get $l5
    local.set $l6
    i32.const 0
    local.set $p0
    local.get $p1
    local.set $p1
    local.get $p1
    local.get $l4
    i32.mul
    local.get $l7
    i32.add
    local.set $l7
    local.get $p3
    local.set $p0
    local.get $p2
    local.set $p1
    i32.const 0
    local.set $l6
    local.get $p0
    local.set $p0
    local.get $p0
    local.get $l5
    i32.mul
    local.get $l7
    i32.add
    local.get $l4
    i32.const 65535
    i32.and
    local.tee $l4
    local.get $l5
    i32.const 65535
    i32.and
    local.tee $l5
    i32.mul
    local.tee $p2
    i32.const 16
    i32.shr_u
    local.get $l4
    local.get $l9
    i32.mul
    i32.add
    local.tee $l4
    i32.const 16
    i32.shr_u
    i32.add
    local.get $l5
    local.get $l8
    i32.mul
    local.get $l4
    i32.const 65535
    i32.and
    i32.add
    local.tee $l4
    i32.const 16
    i32.shr_u
    i32.add
    local.set $p0
    local.get $p0
    local.set $p1
    i32.const 0
    local.set $p0
    local.get $p1
    global.set $g3
    local.get $p0
    local.get $p2
    i32.const 65535
    i32.and
    local.get $l4
    i32.const 16
    i32.shl
    i32.or
    i32.or
    return)
  (func $f18 (type $t2) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    local.get $p0
    local.get $p1
    local.get $p2
    local.get $p3
    call $f17
    local.set $p3
    local.get $p3
    return)
  (table $__indirect_function_table 6 6 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4560))
  (global $g1 (mut i32) (i32.const 0))
  (global $g2 (mut i32) (i32.const 0))
  (global $g3 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__errno_location" (func $__errno_location))
  (export "__indirect_function_table" (table 0))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (elem $e0 (i32.const 1) func $f0 $f4 $f5 $f6 $f7)
  (data $d0 (i32.const 256) "\8e\99;\9fHh\12s\c2\96P\ba2\fcv\ceH3.\a7\16M\96\a4Go\b8\c51\a1\18j\c0\df\c1|\98\dc\e8{M\a7\f0\11\ecH\c9rq\d2\c2\0f\9b\92\8f\e2'\0do\b8c\d5\178\b4\8e\ee\e3\14\a7\cc\8a\b92\16EH\e5&\ae\90\22ChQz\cf\ea\bdk\b3s+\c0\e9\da\99\83+a\ca\01\b6\deV$J\9e\88\d5\f9\b3ys\f6\22\a4=\14\a6Y\9b\1feL\b4Zt\e3U\a5")
  (data $d1 (i32.const 400) "\ee\a6\a7%\1c\1er\91m\11\c2\cb!M<%%9\12\1d\8e#Ne-e\1f\a4\c8\cf\f8\80")
  (data $d2 (i32.const 432) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\b0\01"))
