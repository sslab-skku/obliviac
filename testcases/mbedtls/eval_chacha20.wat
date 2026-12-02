(module
  (type $t0 (func (param i32 i32 i32) (result i32)))
  (type $t1 (func (param i32) (result i32)))
  (type $t2 (func (param i32 i32 i32 i32) (result i32)))
  (type $t3 (func (param i32 i32)))
  (type $t4 (func (param i32 i32 i32 i32)))
  (type $t5 (func (param i32 i32 i32)))
  (type $t6 (func (param i32)))
  (type $t7 (func (result i32)))
  (func $eval_chacha20 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i64) (local $l16 i64) (local $l17 i64) (local $l18 i64) (local $l19 i64) (local $l20 i64)
    global.get $g0
    i32.const 240
    i32.sub
    local.tee $l8
    global.set $g0
    local.get $l8
    i32.const 8
    i32.add
    local.tee $l3
    i32.const 0
    i32.const 64
    i32.const 1104
    i32.load
    call_indirect $__indirect_function_table (type $t0)
    drop
    local.get $l3
    i32.const -64
    i32.sub
    i32.const 0
    i32.const 64
    i32.const 1104
    i32.load
    call_indirect $__indirect_function_table (type $t0)
    drop
    local.get $l3
    i32.const 64
    i32.store offset=128
    local.get $l3
    i32.const 132
    i32.add
    i32.const 0
    i32.const 72
    i32.const 1104
    i32.load
    call_indirect $__indirect_function_table (type $t0)
    drop
    local.get $l3
    i64.const 0
    i64.store offset=224
    local.get $l3
    i64.const 0
    i64.store offset=216
    local.get $l3
    i64.const 0
    i64.store offset=208
    local.get $p0
    i32.const 0
    i32.gt_s
    if $I0
      loop $L1
        local.get $l8
        i32.const 8
        i32.add
        local.tee $l3
        i64.const 7719281312240119090
        i64.store offset=8 align=4
        local.get $l3
        i64.const 3684054920433006693
        i64.store align=4
        local.get $l3
        i32.const 1024
        i32.load align=1
        i32.store offset=16
        local.get $l3
        i32.const 1028
        i32.load align=1
        i32.store offset=20
        local.get $l3
        i32.const 1032
        i32.load align=1
        i32.store offset=24
        local.get $l3
        i32.const 1036
        i32.load align=1
        i32.store offset=28
        local.get $l3
        i32.const 1040
        i32.load align=1
        i32.store offset=32
        local.get $l3
        i32.const 1044
        i32.load align=1
        i32.store offset=36
        local.get $l3
        i32.const 1048
        i32.load align=1
        i32.store offset=40
        local.get $l3
        i32.const 1052
        i32.load align=1
        i32.store offset=44
        global.get $g0
        i32.const -64
        i32.add
        local.tee $l5
        global.set $g0
        local.get $l3
        i32.const 0
        i32.store offset=48
        local.get $l3
        i32.const 1056
        i32.load align=1
        i32.store offset=52
        local.get $l3
        i32.const 1060
        i32.load align=1
        i32.store offset=56
        local.get $l3
        i32.const 1064
        i32.load align=1
        i32.store offset=60
        local.get $l3
        i32.const -64
        i32.sub
        i32.const 0
        i32.const 64
        i32.const 1104
        i32.load
        call_indirect $__indirect_function_table (type $t0)
        drop
        local.get $l3
        i32.const 64
        i32.store offset=128
        block $B2
          block $B3
            block $B4
              i32.const 0
              local.tee $l4
              br_if $B4
              local.get $l5
              i64.const 0
              i64.store offset=56
              local.get $l5
              i64.const 0
              i64.store offset=48
              local.get $l5
              i64.const 0
              i64.store offset=40
              local.get $l5
              i64.const 0
              i64.store offset=32
              local.get $l5
              i64.const 0
              i64.store offset=24
              local.get $l5
              i64.const 0
              i64.store offset=16
              local.get $l5
              i64.const 0
              i64.store offset=8
              local.get $l5
              i64.const 0
              i64.store
              local.get $l3
              i32.const 64
              local.get $l5
              local.get $l5
              call $f1
              local.tee $l4
              br_if $B4
              local.get $l3
              i32.const 132
              i32.add
              local.tee $l6
              local.tee $l4
              local.get $l5
              i32.load8_u offset=3
              i32.const 24
              i32.shl
              i32.const 251658240
              i32.and
              local.get $l5
              i32.load16_u align=1
              local.get $l5
              i32.load8_u offset=2
              i32.const 16
              i32.shl
              i32.or
              i32.or
              i32.store
              local.get $l4
              local.get $l5
              i32.load offset=4 align=1
              i32.const 268435452
              i32.and
              i32.store offset=4
              local.get $l4
              local.get $l5
              i32.load offset=8 align=1
              i32.const 268435452
              i32.and
              i32.store offset=8
              local.get $l4
              local.get $l5
              i32.load offset=12 align=1
              i32.const 268435452
              i32.and
              i32.store offset=12
              local.get $l4
              local.get $l5
              i32.load offset=16 align=1
              i32.store offset=16
              local.get $l4
              local.get $l5
              i32.load offset=20 align=1
              i32.store offset=20
              local.get $l4
              local.get $l5
              i32.load offset=24 align=1
              i32.store offset=24
              local.get $l5
              i32.load offset=28 align=1
              local.set $l7
              local.get $l4
              i64.const 0
              i64.store offset=32 align=4
              local.get $l4
              local.get $l7
              i32.store offset=28
              local.get $l4
              i64.const 0
              i64.store offset=40 align=4
              local.get $l4
              i32.const 0
              i32.store offset=48
              local.get $l4
              i32.const 52
              i32.add
              i32.const 0
              i32.const 16
              i32.const 1104
              i32.load
              call_indirect $__indirect_function_table (type $t0)
              drop
              local.get $l4
              i32.const 0
              i32.store offset=68
              i32.const 0
              local.tee $l4
              i32.eqz
              br_if $B3
            end
            local.get $l5
            i32.const 0
            i32.const 64
            i32.const 1104
            i32.load
            call_indirect $__indirect_function_table (type $t0)
            drop
            br $B2
          end
          local.get $l3
          i64.const 0
          i64.store offset=208
          local.get $l3
          i32.const 0
          i32.store offset=228
          local.get $l3
          i32.const 1
          i32.store offset=224
          local.get $l3
          i64.const 0
          i64.store offset=216
          local.get $l5
          i32.const 0
          i32.const 64
          i32.const 1104
          i32.load
          call_indirect $__indirect_function_table (type $t0)
          drop
          i32.const -84
          local.set $l4
          local.get $l3
          i32.load offset=224
          i32.const 1
          i32.ne
          br_if $B2
          local.get $l3
          local.get $l3
          i64.load offset=208
          i64.store offset=208
          local.get $l6
          i32.const 0
          i32.const 0
          call $f3
          local.tee $l4
          br_if $B2
          global.get $g0
          i32.const 16
          i32.sub
          local.tee $l6
          global.set $g0
          i32.const -84
          local.set $l4
          block $B5
            local.get $l3
            i32.load offset=224
            local.tee $l7
            i32.const 1
            i32.sub
            i32.const 1
            i32.gt_u
            br_if $B5
            block $B6
              local.get $l7
              i32.const 1
              i32.ne
              br_if $B6
              local.get $l3
              i32.const 2
              i32.store offset=224
              local.get $l3
              i32.load offset=208
              i32.const 15
              i32.and
              local.tee $l4
              i32.eqz
              br_if $B6
              local.get $l6
              i64.const 0
              i64.store offset=7 align=1
              local.get $l6
              i64.const 0
              i64.store
              local.get $l3
              i32.const 132
              i32.add
              local.get $l6
              i32.const 16
              local.get $l4
              i32.sub
              call $f3
              local.tee $l4
              br_if $B5
            end
            local.get $l3
            local.get $l3
            i64.load offset=216
            i64.const 32
            i64.add
            i64.store offset=216
            block $B7
              local.get $l3
              i32.load offset=228
              i32.eqz
              if $I8
                local.get $l3
                i32.const 32
                i32.const 1072
                local.get $p1
                call $f1
                local.tee $l4
                br_if $B5
                local.get $l3
                i32.const 132
                i32.add
                local.get $p1
                i32.const 32
                call $f3
                local.tee $l4
                i32.eqz
                br_if $B7
                br $B5
              end
              local.get $l3
              i32.const 132
              i32.add
              i32.const 1072
              i32.const 32
              call $f3
              local.tee $l4
              br_if $B5
              local.get $l3
              i32.const 32
              i32.const 1072
              local.get $p1
              call $f1
              local.tee $l4
              br_if $B5
            end
            i32.const 0
            local.set $l4
          end
          local.get $l6
          i32.const 16
          i32.add
          global.set $g0
          local.get $l4
          br_if $B2
          global.get $g0
          i32.const 16
          i32.sub
          local.tee $l4
          global.set $g0
          i32.const -84
          local.set $l6
          block $B9
            block $B10
              block $B11
                block $B12
                  local.get $l3
                  i32.load offset=224
                  br_table $B9 $B12 $B11 $B10
                end
                local.get $l3
                i32.load offset=208
                i32.const 15
                i32.and
                local.tee $l6
                i32.eqz
                br_if $B10
                local.get $l4
                i64.const 0
                i64.store offset=7 align=1
                local.get $l4
                i64.const 0
                i64.store
                local.get $l3
                i32.const 132
                i32.add
                local.get $l4
                i32.const 16
                local.get $l6
                i32.sub
                call $f3
                local.tee $l6
                i32.eqz
                br_if $B10
                br $B9
              end
              local.get $l3
              i32.load offset=216
              i32.const 15
              i32.and
              local.tee $l6
              i32.eqz
              br_if $B10
              local.get $l4
              i64.const 0
              i64.store offset=7 align=1
              local.get $l4
              i64.const 0
              i64.store
              local.get $l3
              i32.const 132
              i32.add
              local.get $l4
              i32.const 16
              local.get $l6
              i32.sub
              call $f3
              local.tee $l6
              br_if $B9
            end
            local.get $l3
            i32.const 3
            i32.store offset=224
            local.get $l4
            local.get $l3
            i64.load offset=208
            i64.store
            local.get $l4
            local.get $l3
            i64.load offset=216
            i64.store offset=8
            local.get $l3
            i32.const 132
            i32.add
            local.tee $l3
            local.get $l4
            i32.const 16
            call $f3
            local.tee $l6
            br_if $B9
            local.get $l3
            i32.load offset=68
            local.tee $l7
            if $I13
              local.get $l7
              local.get $l3
              i32.const 52
              i32.add
              local.tee $l6
              i32.add
              i32.const 1
              i32.store8
              local.get $l3
              local.get $l3
              i32.load offset=68
              local.tee $l7
              i32.const 1
              i32.add
              local.tee $l9
              i32.store offset=68
              local.get $l6
              local.get $l9
              i32.add
              i32.const 0
              i32.const 15
              local.get $l7
              i32.sub
              call $f6
              drop
              local.get $l3
              i32.const 1
              local.get $l6
              i32.const 0
              call $f4
            end
            local.get $l3
            i32.load offset=28
            local.set $l9
            local.get $l3
            i64.load32_u offset=24
            local.set $l16
            local.get $l3
            i64.load32_u offset=20
            local.set $l15
            local.get $p2
            local.get $l3
            i32.load offset=48
            local.get $l3
            i32.load offset=44
            local.tee $l11
            i64.extend_i32_u
            local.get $l3
            i32.load offset=40
            local.tee $l12
            i64.extend_i32_u
            local.get $l3
            i32.load offset=36
            local.tee $l13
            i64.extend_i32_u
            local.get $l3
            i32.load offset=32
            local.tee $l7
            i64.extend_i32_u
            i64.const 5
            i64.add
            local.tee $l17
            i64.const 32
            i64.shr_u
            i64.add
            local.tee $l18
            i64.const 32
            i64.shr_u
            i64.add
            local.tee $l19
            i64.const 32
            i64.shr_u
            i64.add
            local.tee $l20
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.add
            i32.const 2
            i32.shr_u
            local.tee $l10
            i32.const 1
            i32.sub
            local.tee $l6
            local.get $l7
            i32.and
            i32.const 0
            local.get $l10
            i32.sub
            local.tee $l7
            local.get $l17
            i32.wrap_i64
            i32.and
            i32.or
            local.tee $l10
            local.get $l3
            i32.load offset=16
            i32.add
            local.tee $l3
            i32.store8
            local.get $p2
            local.get $l3
            i32.const 24
            i32.shr_u
            i32.store8 offset=3
            local.get $p2
            local.get $l3
            i32.const 16
            i32.shr_u
            i32.store8 offset=2
            local.get $p2
            local.get $l3
            i32.const 8
            i32.shr_u
            i32.store8 offset=1
            local.get $p2
            local.get $l3
            local.get $l10
            i32.lt_u
            i64.extend_i32_u
            local.get $l15
            local.get $l6
            local.get $l13
            i32.and
            local.get $l7
            local.get $l18
            i32.wrap_i64
            i32.and
            i32.or
            i64.extend_i32_u
            i64.add
            i64.add
            local.tee $l15
            i64.store8 offset=4
            local.get $p2
            local.get $l15
            i64.const 24
            i64.shr_u
            i64.store8 offset=7
            local.get $p2
            local.get $l15
            i64.const 16
            i64.shr_u
            i64.store8 offset=6
            local.get $p2
            local.get $l15
            i64.const 8
            i64.shr_u
            i64.store8 offset=5
            local.get $p2
            local.get $l16
            local.get $l6
            local.get $l12
            i32.and
            local.get $l7
            local.get $l19
            i32.wrap_i64
            i32.and
            i32.or
            i64.extend_i32_u
            i64.add
            local.get $l15
            i64.const 32
            i64.shr_u
            i64.add
            local.tee $l15
            i64.store8 offset=8
            local.get $p2
            local.get $l15
            i64.const 24
            i64.shr_u
            i64.store8 offset=11
            local.get $p2
            local.get $l15
            i64.const 16
            i64.shr_u
            i64.store8 offset=10
            local.get $p2
            local.get $l15
            i64.const 8
            i64.shr_u
            i64.store8 offset=9
            local.get $p2
            local.get $l15
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get $l9
            local.get $l6
            local.get $l11
            i32.and
            local.get $l7
            local.get $l20
            i32.wrap_i64
            i32.and
            i32.or
            i32.add
            i32.add
            local.tee $l3
            i32.store8 offset=12
            local.get $p2
            local.get $l3
            i32.const 24
            i32.shr_u
            i32.store8 offset=15
            local.get $p2
            local.get $l3
            i32.const 16
            i32.shr_u
            i32.store8 offset=14
            local.get $p2
            local.get $l3
            i32.const 8
            i32.shr_u
            i32.store8 offset=13
            i32.const 0
            local.set $l6
          end
          local.get $l4
          i32.const 16
          i32.add
          global.set $g0
          local.get $l6
          local.set $l4
        end
        local.get $l5
        i32.const -64
        i32.sub
        global.set $g0
        local.get $l14
        i32.const 1
        i32.add
        local.tee $l14
        local.get $p0
        i32.ne
        br_if $L1
      end
    end
    local.get $l8
    i32.const 240
    i32.add
    global.set $g0
    local.get $l4)
  (func $f1 (type $t2) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (result i32)
    (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const -64
      i32.sub
      local.set $l8
      local.get $p0
      i32.load offset=128
      local.set $l4
      loop $L1
        local.get $l4
        i32.const 63
        i32.le_u
        if $I2
          local.get $p3
          local.get $l6
          i32.add
          local.get $l4
          local.get $l8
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
          local.tee $l4
          i32.store offset=128
          local.get $l6
          i32.const 1
          i32.add
          local.set $l6
          local.get $p1
          i32.const 1
          i32.sub
          local.tee $p1
          br_if $L1
          br $B0
        end
      end
      local.get $p1
      i32.const 64
      i32.ge_u
      if $I3
        local.get $p0
        i32.const -64
        i32.sub
        local.set $l9
        loop $L4
          local.get $p0
          local.get $l9
          call $f2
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
            local.get $l6
            local.get $l8
            i32.add
            local.tee $l4
            i32.add
            local.get $l8
            local.get $l9
            i32.add
            local.tee $l7
            i32.load8_u
            local.get $p2
            local.get $l4
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 1
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=1
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 2
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=2
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 3
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=3
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 4
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=4
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 5
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=5
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 6
            i32.add
            local.tee $l5
            i32.add
            local.get $l7
            i32.load8_u offset=6
            local.get $p2
            local.get $l5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $p3
            local.get $l4
            i32.const 7
            i32.add
            local.tee $l4
            i32.add
            local.get $l7
            i32.load8_u offset=7
            local.get $p2
            local.get $l4
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get $l8
            i32.const 56
            i32.lt_u
            local.set $l4
            local.get $l8
            i32.const 8
            i32.add
            local.set $l8
            local.get $l4
            br_if $L5
          end
          local.get $l6
          i32.const -64
          i32.sub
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
      i32.const -64
      i32.sub
      local.tee $l7
      call $f2
      local.get $p0
      local.get $p0
      i32.load offset=48
      i32.const 1
      i32.add
      i32.store offset=48
      i32.const 0
      local.set $l4
      local.get $p1
      i32.const 1
      i32.ne
      if $I6
        local.get $p1
        i32.const 62
        i32.and
        local.set $l9
        i32.const 0
        local.set $l8
        loop $L7
          local.get $p3
          local.get $l4
          local.get $l6
          i32.add
          local.tee $l5
          i32.add
          local.get $l4
          local.get $l7
          i32.add
          i32.load8_u
          local.get $p2
          local.get $l5
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get $p3
          local.get $l4
          i32.const 1
          i32.or
          local.tee $l5
          local.get $l6
          i32.add
          local.tee $l10
          i32.add
          local.get $l5
          local.get $l7
          i32.add
          i32.load8_u
          local.get $p2
          local.get $l10
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get $l4
          i32.const 2
          i32.add
          local.set $l4
          local.get $l8
          i32.const 2
          i32.add
          local.tee $l8
          local.get $l9
          i32.ne
          br_if $L7
        end
      end
      local.get $p1
      i32.const 1
      i32.and
      if $I8
        local.get $p3
        local.get $l4
        local.get $l6
        i32.add
        local.tee $l6
        i32.add
        local.get $l4
        local.get $l7
        i32.add
        i32.load8_u
        local.get $p2
        local.get $l6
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
  (func $f2 (type $t3) (param $p0 i32) (param $p1 i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32) (local $l24 i64) (local $l25 i64) (local $l26 i64) (local $l27 i64) (local $l28 i64) (local $l29 i64) (local $l30 i64) (local $l31 i64)
    global.get $g0
    i32.const -64
    i32.add
    local.tee $l2
    global.set $g0
    local.get $l2
    local.get $p0
    i64.load offset=40 align=4
    local.tee $l24
    i64.store offset=40
    local.get $l2
    local.get $p0
    i64.load offset=56 align=4
    local.tee $l25
    i64.store offset=56
    local.get $l2
    local.get $p0
    i64.load offset=24 align=4
    local.tee $l26
    i64.store offset=24
    local.get $l2
    local.get $p0
    i64.load offset=32 align=4
    local.tee $l27
    i64.store offset=32
    local.get $l2
    local.get $p0
    i64.load offset=48 align=4
    local.tee $l28
    i64.store offset=48
    local.get $l2
    local.get $p0
    i64.load offset=16 align=4
    local.tee $l29
    i64.store offset=16
    local.get $l2
    local.get $p0
    i64.load align=4
    local.tee $l30
    i64.store
    local.get $l2
    local.get $p0
    i64.load offset=8 align=4
    local.tee $l31
    i64.store offset=8
    local.get $l24
    i32.wrap_i64
    local.set $l7
    local.get $l25
    i32.wrap_i64
    local.set $l14
    local.get $l31
    i32.wrap_i64
    local.set $l8
    local.get $l26
    i32.wrap_i64
    local.set $l3
    local.get $l27
    i32.wrap_i64
    local.set $l9
    local.get $l28
    i32.wrap_i64
    local.set $l10
    local.get $l29
    i32.wrap_i64
    local.set $l5
    local.get $l30
    i32.wrap_i64
    local.set $l11
    local.get $l2
    i32.load offset=4
    local.set $l15
    local.get $l2
    i32.load offset=44
    local.set $l12
    local.get $l2
    i32.load offset=60
    local.set $l13
    local.get $l2
    i32.load offset=12
    local.set $l16
    local.get $l2
    i32.load offset=28
    local.set $l4
    local.get $l2
    i32.load offset=36
    local.set $l17
    local.get $l2
    i32.load offset=52
    local.set $l18
    local.get $l2
    i32.load offset=20
    local.set $l6
    loop $L0
      local.get $l4
      local.get $l12
      local.get $l13
      local.get $l4
      local.get $l16
      i32.add
      local.tee $l16
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l13
      i32.add
      local.tee $l12
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l4
      local.get $l16
      i32.add
      local.tee $l19
      local.get $l5
      local.get $l9
      local.get $l10
      local.get $l5
      local.get $l11
      i32.add
      local.tee $l11
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l10
      i32.add
      local.tee $l9
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l5
      local.get $l11
      i32.add
      local.tee $l11
      local.get $l10
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l10
      local.get $l9
      i32.add
      local.tee $l9
      local.get $l5
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l5
      i32.add
      local.tee $l16
      local.get $l3
      local.get $l7
      local.get $l14
      local.get $l3
      local.get $l8
      i32.add
      local.tee $l8
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l14
      i32.add
      local.tee $l7
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l3
      local.get $l8
      i32.add
      local.tee $l8
      local.get $l14
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l20
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l14
      local.get $l6
      local.get $l17
      local.get $l18
      local.get $l6
      local.get $l15
      i32.add
      local.tee $l15
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l17
      i32.add
      local.tee $l18
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l6
      local.get $l15
      i32.add
      local.tee $l15
      local.get $l17
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l21
      local.get $l18
      i32.add
      local.tee $l22
      i32.add
      local.tee $l17
      local.get $l5
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l5
      local.get $l16
      i32.add
      local.tee $l16
      local.get $l14
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l14
      local.get $l17
      i32.add
      local.tee $l17
      local.get $l5
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l5
      local.get $l9
      local.get $l21
      local.get $l8
      local.get $l12
      local.get $l13
      local.get $l19
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l13
      i32.add
      local.tee $l12
      local.get $l4
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l4
      i32.add
      local.tee $l8
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l18
      i32.add
      local.tee $l9
      local.get $l4
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l4
      local.get $l8
      i32.add
      local.tee $l8
      local.get $l18
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l18
      local.get $l9
      i32.add
      local.tee $l9
      local.get $l4
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l4
      local.get $l12
      local.get $l10
      local.get $l15
      local.get $l7
      local.get $l20
      i32.add
      local.tee $l7
      local.get $l3
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l3
      i32.add
      local.tee $l10
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l19
      i32.add
      local.tee $l12
      local.get $l3
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l3
      local.get $l10
      i32.add
      local.tee $l15
      local.get $l19
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l10
      local.get $l12
      i32.add
      local.tee $l12
      local.get $l3
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l3
      local.get $l7
      local.get $l13
      local.get $l6
      local.get $l22
      i32.xor
      i32.const 7
      i32.rotl
      local.tee $l6
      local.get $l11
      i32.add
      local.tee $l11
      i32.xor
      i32.const 16
      i32.rotl
      local.tee $l13
      i32.add
      local.tee $l7
      local.get $l6
      i32.xor
      i32.const 12
      i32.rotl
      local.tee $l6
      local.get $l11
      i32.add
      local.tee $l11
      local.get $l13
      i32.xor
      i32.const 8
      i32.rotl
      local.tee $l13
      local.get $l7
      i32.add
      local.tee $l7
      local.get $l6
      i32.xor
      i32.const 7
      i32.rotl
      local.set $l6
      local.get $l23
      i32.const 1
      i32.add
      local.tee $l23
      i32.const 10
      i32.ne
      br_if $L0
    end
    local.get $l2
    local.get $l11
    local.get $p0
    i32.load
    i32.add
    i32.store
    local.get $l2
    local.get $l15
    local.get $p0
    i32.load offset=4
    i32.add
    i32.store offset=4
    local.get $l2
    local.get $l8
    local.get $p0
    i32.load offset=8
    i32.add
    i32.store offset=8
    local.get $l2
    local.get $l16
    local.get $p0
    i32.load offset=12
    i32.add
    i32.store offset=12
    local.get $l2
    local.get $l5
    local.get $p0
    i32.load offset=16
    i32.add
    i32.store offset=16
    local.get $l2
    local.get $l6
    local.get $p0
    i32.load offset=20
    i32.add
    i32.store offset=20
    local.get $l2
    local.get $l3
    local.get $p0
    i32.load offset=24
    i32.add
    i32.store offset=24
    local.get $l2
    local.get $l4
    local.get $p0
    i32.load offset=28
    i32.add
    i32.store offset=28
    local.get $l2
    local.get $l9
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
    local.get $l7
    local.get $p0
    i32.load offset=40
    i32.add
    i32.store offset=40
    local.get $l2
    local.get $l12
    local.get $p0
    i32.load offset=44
    i32.add
    i32.store offset=44
    local.get $l2
    local.get $l10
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
    local.get $l14
    local.get $p0
    i32.load offset=56
    i32.add
    i32.store offset=56
    local.get $l2
    local.get $l13
    local.get $p0
    i32.load offset=60
    i32.add
    i32.store offset=60
    i32.const 0
    local.set $l4
    loop $L1
      local.get $p1
      local.get $l4
      i32.const 2
      i32.shl
      local.tee $l3
      i32.add
      local.tee $p0
      local.get $l2
      local.get $l3
      i32.add
      i32.load
      local.tee $l3
      i32.store8
      local.get $p0
      local.get $l3
      i32.const 8
      i32.shr_u
      i32.store8 offset=1
      local.get $p0
      local.get $l3
      i32.const 16
      i32.shr_u
      i32.store8 offset=2
      local.get $p0
      local.get $l3
      i32.const 24
      i32.shr_u
      i32.store8 offset=3
      local.get $l4
      i32.const 1
      i32.add
      local.tee $l4
      i32.const 16
      i32.ne
      br_if $L1
    end
    local.get $l2
    i32.const 0
    i32.const 64
    i32.const 1104
    i32.load
    call_indirect $__indirect_function_table (type $t0)
    drop
    local.get $l2
    i32.const -64
    i32.sub
    global.set $g0)
  (func $f3 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i32)
    block $B0
      local.get $p2
      i32.eqz
      br_if $B0
      block $B1
        local.get $p0
        i32.load offset=68
        local.tee $l3
        i32.eqz
        if $I2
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
        i32.const 16
        local.get $l3
        i32.sub
        local.tee $l3
        local.get $p2
        i32.gt_u
        if $I3
          local.get $l5
          local.get $p1
          local.get $p2
          call $f5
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
        call $f5
        local.get $p0
        i32.const 0
        i32.store offset=68
        local.get $p0
        i32.const 1
        local.get $l4
        i32.const 1
        call $f4
        local.get $p2
        local.get $l3
        i32.sub
        local.set $p2
      end
      local.get $p2
      i32.const 16
      i32.lt_u
      if $I4 (result i32)
        local.get $p2
      else
        local.get $p0
        local.get $p2
        i32.const 4
        i32.shr_u
        local.get $p1
        local.get $l3
        i32.add
        i32.const 1
        call $f4
        local.get $l3
        local.get $p2
        i32.const -16
        i32.and
        i32.add
        local.set $l3
        local.get $p2
        i32.const 15
        i32.and
      end
      local.tee $l4
      i32.eqz
      br_if $B0
      local.get $p0
      local.get $l4
      i32.store offset=68
      local.get $p0
      i32.const 52
      i32.add
      local.get $p1
      local.get $l3
      i32.add
      local.get $l4
      call $f5
    end
    i32.const 0)
  (func $f4 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32)
    (local $l4 i64) (local $l5 i64) (local $l6 i64) (local $l7 i64) (local $l8 i64) (local $l9 i64) (local $l10 i64) (local $l11 i64) (local $l12 i64) (local $l13 i64) (local $l14 i64) (local $l15 i64) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32)
    local.get $p0
    i32.load offset=4
    local.tee $l18
    i32.const 2
    i32.shr_u
    local.get $l18
    i32.add
    i64.extend_i32_u
    local.set $l12
    local.get $p0
    i32.load offset=8
    local.tee $l19
    i32.const 2
    i32.shr_u
    local.get $l19
    i32.add
    i64.extend_i32_u
    local.set $l10
    local.get $p0
    i32.load offset=12
    local.tee $l20
    i32.const 2
    i32.shr_u
    local.get $l20
    i32.add
    i64.extend_i32_u
    local.set $l8
    local.get $p0
    i32.load offset=48
    local.set $l16
    local.get $p0
    i32.load offset=44
    local.set $l17
    local.get $p0
    i32.load offset=40
    local.set $l21
    local.get $p0
    i32.load offset=36
    local.set $l22
    local.get $p0
    i32.load offset=32
    local.set $l23
    local.get $l20
    i64.extend_i32_u
    local.set $l15
    local.get $l19
    i64.extend_i32_u
    local.set $l13
    local.get $l18
    i64.extend_i32_u
    local.set $l11
    local.get $p0
    i32.load
    local.tee $l20
    i64.extend_i32_u
    local.set $l9
    i32.const 0
    local.set $l19
    i32.const 0
    local.set $l18
    loop $L0
      local.get $l17
      i64.extend_i32_u
      local.get $l21
      i64.extend_i32_u
      local.get $l22
      i64.extend_i32_u
      local.get $p2
      local.get $l18
      i32.add
      local.tee $l17
      i64.load32_u align=1
      local.get $l23
      i64.extend_i32_u
      i64.add
      local.tee $l4
      i64.const 32
      i64.shr_u
      i64.add
      local.get $l17
      i64.load32_u offset=4 align=1
      i64.add
      local.tee $l5
      i64.const 32
      i64.shr_u
      i64.add
      local.get $l17
      i64.load32_u offset=8 align=1
      i64.add
      local.tee $l6
      i64.const 32
      i64.shr_u
      i64.add
      local.get $l17
      i64.load32_u offset=12 align=1
      i64.add
      local.tee $l7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get $p3
      local.get $l16
      i32.add
      i32.add
      local.tee $l16
      local.get $l20
      i32.mul
      local.get $l5
      i64.const 4294967295
      i64.and
      local.tee $l5
      local.get $l13
      i64.mul
      local.get $l4
      i64.const 4294967295
      i64.and
      local.tee $l4
      local.get $l15
      i64.mul
      i64.add
      local.get $l6
      i64.const 4294967295
      i64.and
      local.tee $l6
      local.get $l11
      i64.mul
      i64.add
      local.get $l7
      i64.const 4294967295
      i64.and
      local.tee $l7
      local.get $l9
      i64.mul
      i64.add
      local.get $l16
      i64.extend_i32_u
      local.tee $l14
      local.get $l8
      i64.mul
      i64.add
      local.get $l5
      local.get $l11
      i64.mul
      local.get $l4
      local.get $l13
      i64.mul
      i64.add
      local.get $l6
      local.get $l9
      i64.mul
      i64.add
      local.get $l7
      local.get $l8
      i64.mul
      i64.add
      local.get $l10
      local.get $l14
      i64.mul
      i64.add
      local.get $l5
      local.get $l9
      i64.mul
      local.get $l4
      local.get $l11
      i64.mul
      i64.add
      local.get $l6
      local.get $l8
      i64.mul
      i64.add
      local.get $l7
      local.get $l10
      i64.mul
      i64.add
      local.get $l5
      local.get $l8
      i64.mul
      local.get $l4
      local.get $l9
      i64.mul
      i64.add
      local.get $l6
      local.get $l10
      i64.mul
      i64.add
      local.get $l7
      local.get $l12
      i64.mul
      i64.add
      local.tee $l5
      i64.const 32
      i64.shr_u
      i64.add
      local.get $l12
      local.get $l14
      i64.mul
      i64.add
      local.tee $l4
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l6
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.tee $l16
      i32.const 3
      i32.and
      local.get $l7
      i64.const 4294967295
      i64.and
      local.get $l6
      i64.const 4294967295
      i64.and
      local.get $l4
      i64.const 4294967295
      i64.and
      local.get $l16
      i32.const -4
      i32.and
      i64.extend_i32_u
      local.get $l16
      i32.const 2
      i32.shr_u
      i64.extend_i32_u
      local.get $l5
      i64.const 4294967295
      i64.and
      i64.add
      i64.add
      local.tee $l5
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l4
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l6
      i64.const 32
      i64.shr_u
      i64.add
      local.tee $l7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.add
      local.set $l16
      local.get $l5
      i32.wrap_i64
      local.set $l23
      local.get $l4
      i32.wrap_i64
      local.set $l22
      local.get $l6
      i32.wrap_i64
      local.set $l21
      local.get $l7
      i32.wrap_i64
      local.set $l17
      local.get $l18
      i32.const 16
      i32.add
      local.set $l18
      local.get $l19
      i32.const 1
      i32.add
      local.tee $l19
      local.get $p1
      i32.ne
      br_if $L0
    end
    local.get $p0
    local.get $l16
    i32.store offset=48
    local.get $p0
    local.get $l17
    i32.store offset=44
    local.get $p0
    local.get $l21
    i32.store offset=40
    local.get $p0
    local.get $l22
    i32.store offset=36
    local.get $p0
    local.get $l23
    i32.store offset=32)
  (func $f5 (type $t5) (param $p0 i32) (param $p1 i32) (param $p2 i32)
    (local $l3 i32) (local $l4 i32)
    local.get $p0
    local.get $p2
    i32.add
    local.set $l3
    block $B0
      block $B1
        block $B2
          local.get $p0
          local.get $p1
          i32.xor
          i32.const 3
          i32.and
          i32.eqz
          if $I3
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
            end
            br $B1
          end
          block $B5
            local.get $l3
            i32.const 4
            i32.lt_u
            br_if $B5
            local.get $p0
            local.get $l3
            i32.const 4
            i32.sub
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
            end
            br $B0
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
      local.set $p0
      block $B7
        local.get $l3
        i32.const 64
        i32.lt_u
        br_if $B7
        local.get $p2
        local.get $p0
        i32.const -64
        i32.add
        local.tee $l4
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
          i32.const -64
          i32.sub
          local.set $p1
          local.get $p2
          i32.const -64
          i32.sub
          local.tee $p2
          local.get $l4
          i32.le_u
          br_if $L8
        end
      end
      local.get $p0
      local.get $p2
      i32.le_u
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
        local.get $p0
        i32.lt_u
        br_if $L9
      end
    end
    local.get $p2
    local.get $l3
    i32.lt_u
    if $I10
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
    end)
  (func $f6 (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (result i32)
    (local $l3 i32) (local $l4 i32) (local $l5 i64)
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
      i32.const 1
      i32.sub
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
      i32.const 3
      i32.sub
      local.get $p1
      i32.store8
      local.get $l3
      i32.const 2
      i32.sub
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
      i32.const 4
      i32.sub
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
      i32.const 4
      i32.sub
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
      i32.const 8
      i32.sub
      local.get $p1
      i32.store
      local.get $p2
      i32.const 12
      i32.sub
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
      i32.const 16
      i32.sub
      local.get $p1
      i32.store
      local.get $p2
      i32.const 20
      i32.sub
      local.get $p1
      i32.store
      local.get $p2
      i32.const 24
      i32.sub
      local.get $p1
      i32.store
      local.get $p2
      i32.const 28
      i32.sub
      local.get $p1
      i32.store
      local.get $l4
      local.get $l3
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee $l4
      i32.sub
      local.tee $p2
      i32.const 32
      i32.lt_u
      br_if $B0
      local.get $p1
      i64.extend_i32_u
      i64.const 4294967297
      i64.mul
      local.set $l5
      local.get $l3
      local.get $l4
      i32.add
      local.set $p1
      loop $L1
        local.get $p1
        local.get $l5
        i64.store offset=24
        local.get $p1
        local.get $l5
        i64.store offset=16
        local.get $p1
        local.get $l5
        i64.store offset=8
        local.get $p1
        local.get $l5
        i64.store
        local.get $p1
        i32.const 32
        i32.add
        local.set $p1
        local.get $p2
        i32.const 32
        i32.sub
        local.tee $p2
        i32.const 31
        i32.gt_u
        br_if $L1
      end
    end
    local.get $p0)
  (func $malloc (type $t1) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l10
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
                        local.get $p0
                        i32.const 244
                        i32.le_u
                        if $I10
                          i32.const 1116
                          i32.load
                          local.tee $l4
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
                          local.tee $l6
                          i32.const 3
                          i32.shr_u
                          local.tee $p0
                          i32.shr_u
                          local.tee $l1
                          i32.const 3
                          i32.and
                          if $I11
                            block $B12
                              local.get $l1
                              i32.const -1
                              i32.xor
                              i32.const 1
                              i32.and
                              local.get $p0
                              i32.add
                              local.tee $l2
                              i32.const 3
                              i32.shl
                              local.tee $l1
                              i32.const 1156
                              i32.add
                              local.tee $p0
                              local.get $l1
                              i32.const 1164
                              i32.add
                              i32.load
                              local.tee $l1
                              i32.load offset=8
                              local.tee $l5
                              i32.eq
                              if $I13
                                i32.const 1116
                                local.get $l4
                                i32.const -2
                                local.get $l2
                                i32.rotl
                                i32.and
                                i32.store
                                br $B12
                              end
                              local.get $l5
                              local.get $p0
                              i32.store offset=12
                              local.get $p0
                              local.get $l5
                              i32.store offset=8
                            end
                            local.get $l1
                            i32.const 8
                            i32.add
                            local.set $p0
                            local.get $l1
                            local.get $l2
                            i32.const 3
                            i32.shl
                            local.tee $l2
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get $l1
                            local.get $l2
                            i32.add
                            local.tee $l1
                            local.get $l1
                            i32.load offset=4
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            br $B0
                          end
                          local.get $l6
                          i32.const 1124
                          i32.load
                          local.tee $l8
                          i32.le_u
                          br_if $B9
                          local.get $l1
                          if $I14
                            block $B15
                              i32.const 2
                              local.get $p0
                              i32.shl
                              local.tee $l2
                              i32.const 0
                              local.get $l2
                              i32.sub
                              i32.or
                              local.get $l1
                              local.get $p0
                              i32.shl
                              i32.and
                              i32.ctz
                              local.tee $l1
                              i32.const 3
                              i32.shl
                              local.tee $p0
                              i32.const 1156
                              i32.add
                              local.tee $l2
                              local.get $p0
                              i32.const 1164
                              i32.add
                              i32.load
                              local.tee $p0
                              i32.load offset=8
                              local.tee $l5
                              i32.eq
                              if $I16
                                i32.const 1116
                                local.get $l4
                                i32.const -2
                                local.get $l1
                                i32.rotl
                                i32.and
                                local.tee $l4
                                i32.store
                                br $B15
                              end
                              local.get $l5
                              local.get $l2
                              i32.store offset=12
                              local.get $l2
                              local.get $l5
                              i32.store offset=8
                            end
                            local.get $p0
                            local.get $l6
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get $p0
                            local.get $l6
                            i32.add
                            local.tee $l7
                            local.get $l1
                            i32.const 3
                            i32.shl
                            local.tee $l1
                            local.get $l6
                            i32.sub
                            local.tee $l5
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $p0
                            local.get $l1
                            i32.add
                            local.get $l5
                            i32.store
                            local.get $l8
                            if $I17
                              local.get $l8
                              i32.const -8
                              i32.and
                              i32.const 1156
                              i32.add
                              local.set $l1
                              i32.const 1136
                              i32.load
                              local.set $l2
                              block $B18 (result i32)
                                local.get $l4
                                i32.const 1
                                local.get $l8
                                i32.const 3
                                i32.shr_u
                                i32.shl
                                local.tee $l3
                                i32.and
                                i32.eqz
                                if $I19
                                  i32.const 1116
                                  local.get $l3
                                  local.get $l4
                                  i32.or
                                  i32.store
                                  local.get $l1
                                  br $B18
                                end
                                local.get $l1
                                i32.load offset=8
                              end
                              local.set $l3
                              local.get $l1
                              local.get $l2
                              i32.store offset=8
                              local.get $l3
                              local.get $l2
                              i32.store offset=12
                              local.get $l2
                              local.get $l1
                              i32.store offset=12
                              local.get $l2
                              local.get $l3
                              i32.store offset=8
                            end
                            local.get $p0
                            i32.const 8
                            i32.add
                            local.set $p0
                            i32.const 1136
                            local.get $l7
                            i32.store
                            i32.const 1124
                            local.get $l5
                            i32.store
                            br $B0
                          end
                          i32.const 1120
                          i32.load
                          local.tee $l11
                          i32.eqz
                          br_if $B9
                          local.get $l11
                          i32.ctz
                          i32.const 2
                          i32.shl
                          i32.const 1420
                          i32.add
                          i32.load
                          local.tee $l2
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get $l6
                          i32.sub
                          local.set $l3
                          local.get $l2
                          local.set $l1
                          loop $L20
                            block $B21
                              local.get $l1
                              i32.load offset=16
                              local.tee $p0
                              i32.eqz
                              if $I22
                                local.get $l1
                                i32.load offset=20
                                local.tee $p0
                                i32.eqz
                                br_if $B21
                              end
                              local.get $p0
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get $l6
                              i32.sub
                              local.tee $l1
                              local.get $l3
                              local.get $l1
                              local.get $l3
                              i32.lt_u
                              local.tee $l1
                              select
                              local.set $l3
                              local.get $p0
                              local.get $l2
                              local.get $l1
                              select
                              local.set $l2
                              local.get $p0
                              local.set $l1
                              br $L20
                            end
                          end
                          local.get $l2
                          i32.load offset=24
                          local.set $l9
                          local.get $l2
                          local.get $l2
                          i32.load offset=12
                          local.tee $p0
                          i32.ne
                          if $I23
                            local.get $l2
                            i32.load offset=8
                            local.tee $l1
                            local.get $p0
                            i32.store offset=12
                            local.get $p0
                            local.get $l1
                            i32.store offset=8
                            br $B1
                          end
                          local.get $l2
                          i32.load offset=20
                          local.tee $l1
                          if $I24 (result i32)
                            local.get $l2
                            i32.const 20
                            i32.add
                          else
                            local.get $l2
                            i32.load offset=16
                            local.tee $l1
                            i32.eqz
                            br_if $B8
                            local.get $l2
                            i32.const 16
                            i32.add
                          end
                          local.set $l5
                          loop $L25
                            local.get $l5
                            local.set $l7
                            local.get $l1
                            local.tee $p0
                            i32.const 20
                            i32.add
                            local.set $l5
                            local.get $p0
                            i32.load offset=20
                            local.tee $l1
                            br_if $L25
                            local.get $p0
                            i32.const 16
                            i32.add
                            local.set $l5
                            local.get $p0
                            i32.load offset=16
                            local.tee $l1
                            br_if $L25
                          end
                          local.get $l7
                          i32.const 0
                          i32.store
                          br $B1
                        end
                        i32.const -1
                        local.set $l6
                        local.get $p0
                        i32.const -65
                        i32.gt_u
                        br_if $B9
                        local.get $p0
                        i32.const 11
                        i32.add
                        local.tee $l1
                        i32.const -8
                        i32.and
                        local.set $l6
                        i32.const 1120
                        i32.load
                        local.tee $l7
                        i32.eqz
                        br_if $B9
                        i32.const 31
                        local.set $l8
                        i32.const 0
                        local.get $l6
                        i32.sub
                        local.set $l3
                        local.get $p0
                        i32.const 16777204
                        i32.le_u
                        if $I26
                          local.get $l6
                          i32.const 38
                          local.get $l1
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
                          local.set $l8
                        end
                        block $B27
                          block $B28
                            block $B29
                              local.get $l8
                              i32.const 2
                              i32.shl
                              i32.const 1420
                              i32.add
                              i32.load
                              local.tee $l1
                              i32.eqz
                              if $I30
                                i32.const 0
                                local.set $p0
                                br $B29
                              end
                              i32.const 0
                              local.set $p0
                              local.get $l6
                              i32.const 25
                              local.get $l8
                              i32.const 1
                              i32.shr_u
                              i32.sub
                              i32.const 0
                              local.get $l8
                              i32.const 31
                              i32.ne
                              select
                              i32.shl
                              local.set $l2
                              loop $L31
                                block $B32
                                  local.get $l1
                                  i32.load offset=4
                                  i32.const -8
                                  i32.and
                                  local.get $l6
                                  i32.sub
                                  local.tee $l4
                                  local.get $l3
                                  i32.ge_u
                                  br_if $B32
                                  local.get $l1
                                  local.set $l5
                                  local.get $l4
                                  local.tee $l3
                                  br_if $B32
                                  i32.const 0
                                  local.set $l3
                                  local.get $l1
                                  local.set $p0
                                  br $B28
                                end
                                local.get $p0
                                local.get $l1
                                i32.load offset=20
                                local.tee $l4
                                local.get $l4
                                local.get $l1
                                local.get $l2
                                i32.const 29
                                i32.shr_u
                                i32.const 4
                                i32.and
                                i32.add
                                i32.load offset=16
                                local.tee $l1
                                i32.eq
                                select
                                local.get $p0
                                local.get $l4
                                select
                                local.set $p0
                                local.get $l2
                                i32.const 1
                                i32.shl
                                local.set $l2
                                local.get $l1
                                br_if $L31
                              end
                            end
                            local.get $p0
                            local.get $l5
                            i32.or
                            i32.eqz
                            if $I33
                              i32.const 0
                              local.set $l5
                              i32.const 2
                              local.get $l8
                              i32.shl
                              local.tee $p0
                              i32.const 0
                              local.get $p0
                              i32.sub
                              i32.or
                              local.get $l7
                              i32.and
                              local.tee $p0
                              i32.eqz
                              br_if $B9
                              local.get $p0
                              i32.ctz
                              i32.const 2
                              i32.shl
                              i32.const 1420
                              i32.add
                              i32.load
                              local.set $p0
                            end
                            local.get $p0
                            i32.eqz
                            br_if $B27
                          end
                          loop $L34
                            local.get $p0
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get $l6
                            i32.sub
                            local.tee $l2
                            local.get $l3
                            i32.lt_u
                            local.set $l1
                            local.get $l2
                            local.get $l3
                            local.get $l1
                            select
                            local.set $l3
                            local.get $p0
                            local.get $l5
                            local.get $l1
                            select
                            local.set $l5
                            local.get $p0
                            i32.load offset=16
                            local.tee $l1
                            if $I35 (result i32)
                              local.get $l1
                            else
                              local.get $p0
                              i32.load offset=20
                            end
                            local.tee $p0
                            br_if $L34
                          end
                        end
                        local.get $l5
                        i32.eqz
                        br_if $B9
                        local.get $l3
                        i32.const 1124
                        i32.load
                        local.get $l6
                        i32.sub
                        i32.ge_u
                        br_if $B9
                        local.get $l5
                        i32.load offset=24
                        local.set $l8
                        local.get $l5
                        local.get $l5
                        i32.load offset=12
                        local.tee $p0
                        i32.ne
                        if $I36
                          local.get $l5
                          i32.load offset=8
                          local.tee $l1
                          local.get $p0
                          i32.store offset=12
                          local.get $p0
                          local.get $l1
                          i32.store offset=8
                          br $B2
                        end
                        local.get $l5
                        i32.load offset=20
                        local.tee $l1
                        if $I37 (result i32)
                          local.get $l5
                          i32.const 20
                          i32.add
                        else
                          local.get $l5
                          i32.load offset=16
                          local.tee $l1
                          i32.eqz
                          br_if $B7
                          local.get $l5
                          i32.const 16
                          i32.add
                        end
                        local.set $l2
                        loop $L38
                          local.get $l2
                          local.set $l4
                          local.get $l1
                          local.tee $p0
                          i32.const 20
                          i32.add
                          local.set $l2
                          local.get $p0
                          i32.load offset=20
                          local.tee $l1
                          br_if $L38
                          local.get $p0
                          i32.const 16
                          i32.add
                          local.set $l2
                          local.get $p0
                          i32.load offset=16
                          local.tee $l1
                          br_if $L38
                        end
                        local.get $l4
                        i32.const 0
                        i32.store
                        br $B2
                      end
                      local.get $l6
                      i32.const 1124
                      i32.load
                      local.tee $l5
                      i32.le_u
                      if $I39
                        i32.const 1136
                        i32.load
                        local.set $p0
                        block $B40
                          local.get $l5
                          local.get $l6
                          i32.sub
                          local.tee $l1
                          i32.const 16
                          i32.ge_u
                          if $I41
                            local.get $p0
                            local.get $l6
                            i32.add
                            local.tee $l2
                            local.get $l1
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $p0
                            local.get $l5
                            i32.add
                            local.get $l1
                            i32.store
                            local.get $p0
                            local.get $l6
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            br $B40
                          end
                          local.get $p0
                          local.get $l5
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get $p0
                          local.get $l5
                          i32.add
                          local.tee $l1
                          local.get $l1
                          i32.load offset=4
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          i32.const 0
                          local.set $l2
                          i32.const 0
                          local.set $l1
                        end
                        i32.const 1124
                        local.get $l1
                        i32.store
                        i32.const 1136
                        local.get $l2
                        i32.store
                        local.get $p0
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      local.get $l6
                      i32.const 1128
                      i32.load
                      local.tee $l2
                      i32.lt_u
                      if $I42
                        i32.const 1128
                        local.get $l2
                        local.get $l6
                        i32.sub
                        local.tee $l1
                        i32.store
                        i32.const 1140
                        i32.const 1140
                        i32.load
                        local.tee $p0
                        local.get $l6
                        i32.add
                        local.tee $l2
                        i32.store
                        local.get $l2
                        local.get $l1
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $p0
                        local.get $l6
                        i32.const 3
                        i32.or
                        i32.store offset=4
                        local.get $p0
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      i32.const 0
                      local.set $p0
                      local.get $l6
                      i32.const 47
                      i32.add
                      local.tee $l3
                      block $B43 (result i32)
                        i32.const 1588
                        i32.load
                        if $I44
                          i32.const 1596
                          i32.load
                          br $B43
                        end
                        i32.const 1600
                        i64.const -1
                        i64.store align=4
                        i32.const 1592
                        i64.const 17592186048512
                        i64.store align=4
                        i32.const 1588
                        local.get $l10
                        i32.const 12
                        i32.add
                        i32.const -16
                        i32.and
                        i32.const 1431655768
                        i32.xor
                        i32.store
                        i32.const 1608
                        i32.const 0
                        i32.store
                        i32.const 1560
                        i32.const 0
                        i32.store
                        i32.const 4096
                      end
                      local.tee $l1
                      i32.add
                      local.tee $l4
                      i32.const 0
                      local.get $l1
                      i32.sub
                      local.tee $l7
                      i32.and
                      local.tee $l1
                      local.get $l6
                      i32.le_u
                      br_if $B0
                      i32.const 1556
                      i32.load
                      local.tee $l5
                      if $I45
                        i32.const 1548
                        i32.load
                        local.tee $l8
                        local.get $l1
                        i32.add
                        local.tee $l9
                        local.get $l8
                        i32.le_u
                        br_if $B0
                        local.get $l5
                        local.get $l9
                        i32.lt_u
                        br_if $B0
                      end
                      block $B46
                        i32.const 1560
                        i32.load8_u
                        i32.const 4
                        i32.and
                        i32.eqz
                        if $I47
                          block $B48
                            block $B49
                              block $B50
                                block $B51
                                  i32.const 1140
                                  i32.load
                                  local.tee $l5
                                  if $I52
                                    i32.const 1564
                                    local.set $p0
                                    loop $L53
                                      local.get $p0
                                      i32.load
                                      local.tee $l8
                                      local.get $l5
                                      i32.le_u
                                      if $I54
                                        local.get $l5
                                        local.get $l8
                                        local.get $p0
                                        i32.load offset=4
                                        i32.add
                                        i32.lt_u
                                        br_if $B51
                                      end
                                      local.get $p0
                                      i32.load offset=8
                                      local.tee $p0
                                      br_if $L53
                                    end
                                  end
                                  i32.const 0
                                  call $f8
                                  local.tee $l2
                                  i32.const -1
                                  i32.eq
                                  br_if $B48
                                  local.get $l1
                                  local.set $l4
                                  i32.const 1592
                                  i32.load
                                  local.tee $p0
                                  i32.const 1
                                  i32.sub
                                  local.tee $l5
                                  local.get $l2
                                  i32.and
                                  if $I55
                                    local.get $l1
                                    local.get $l2
                                    i32.sub
                                    local.get $l2
                                    local.get $l5
                                    i32.add
                                    i32.const 0
                                    local.get $p0
                                    i32.sub
                                    i32.and
                                    i32.add
                                    local.set $l4
                                  end
                                  local.get $l4
                                  local.get $l6
                                  i32.le_u
                                  br_if $B48
                                  i32.const 1556
                                  i32.load
                                  local.tee $p0
                                  if $I56
                                    i32.const 1548
                                    i32.load
                                    local.tee $l5
                                    local.get $l4
                                    i32.add
                                    local.tee $l7
                                    local.get $l5
                                    i32.le_u
                                    br_if $B48
                                    local.get $p0
                                    local.get $l7
                                    i32.lt_u
                                    br_if $B48
                                  end
                                  local.get $l4
                                  call $f8
                                  local.tee $p0
                                  local.get $l2
                                  i32.ne
                                  br_if $B50
                                  br $B46
                                end
                                local.get $l4
                                local.get $l2
                                i32.sub
                                local.get $l7
                                i32.and
                                local.tee $l4
                                call $f8
                                local.tee $l2
                                local.get $p0
                                i32.load
                                local.get $p0
                                i32.load offset=4
                                i32.add
                                i32.eq
                                br_if $B49
                                local.get $l2
                                local.set $p0
                              end
                              local.get $p0
                              i32.const -1
                              i32.eq
                              br_if $B48
                              local.get $l6
                              i32.const 48
                              i32.add
                              local.get $l4
                              i32.le_u
                              if $I57
                                local.get $p0
                                local.set $l2
                                br $B46
                              end
                              i32.const 1596
                              i32.load
                              local.tee $l2
                              local.get $l3
                              local.get $l4
                              i32.sub
                              i32.add
                              i32.const 0
                              local.get $l2
                              i32.sub
                              i32.and
                              local.tee $l2
                              call $f8
                              i32.const -1
                              i32.eq
                              br_if $B48
                              local.get $l2
                              local.get $l4
                              i32.add
                              local.set $l4
                              local.get $p0
                              local.set $l2
                              br $B46
                            end
                            local.get $l2
                            i32.const -1
                            i32.ne
                            br_if $B46
                          end
                          i32.const 1560
                          i32.const 1560
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                        end
                        local.get $l1
                        call $f8
                        local.set $l2
                        i32.const 0
                        call $f8
                        local.set $p0
                        local.get $l2
                        i32.const -1
                        i32.eq
                        br_if $B4
                        local.get $p0
                        i32.const -1
                        i32.eq
                        br_if $B4
                        local.get $p0
                        local.get $l2
                        i32.le_u
                        br_if $B4
                        local.get $p0
                        local.get $l2
                        i32.sub
                        local.tee $l4
                        local.get $l6
                        i32.const 40
                        i32.add
                        i32.le_u
                        br_if $B4
                      end
                      i32.const 1548
                      i32.const 1548
                      i32.load
                      local.get $l4
                      i32.add
                      local.tee $p0
                      i32.store
                      i32.const 1552
                      i32.load
                      local.get $p0
                      i32.lt_u
                      if $I58
                        i32.const 1552
                        local.get $p0
                        i32.store
                      end
                      block $B59
                        i32.const 1140
                        i32.load
                        local.tee $l3
                        if $I60
                          i32.const 1564
                          local.set $p0
                          loop $L61
                            local.get $l2
                            local.get $p0
                            i32.load
                            local.tee $l1
                            local.get $p0
                            i32.load offset=4
                            local.tee $l5
                            i32.add
                            i32.eq
                            br_if $B59
                            local.get $p0
                            i32.load offset=8
                            local.tee $p0
                            br_if $L61
                          end
                          br $B6
                        end
                        i32.const 1132
                        i32.load
                        local.tee $p0
                        i32.const 0
                        local.get $p0
                        local.get $l2
                        i32.le_u
                        select
                        i32.eqz
                        if $I62
                          i32.const 1132
                          local.get $l2
                          i32.store
                        end
                        i32.const 0
                        local.set $p0
                        i32.const 1568
                        local.get $l4
                        i32.store
                        i32.const 1564
                        local.get $l2
                        i32.store
                        i32.const 1148
                        i32.const -1
                        i32.store
                        i32.const 1152
                        i32.const 1588
                        i32.load
                        i32.store
                        i32.const 1576
                        i32.const 0
                        i32.store
                        loop $L63
                          local.get $p0
                          i32.const 3
                          i32.shl
                          local.tee $l1
                          i32.const 1164
                          i32.add
                          local.get $l1
                          i32.const 1156
                          i32.add
                          local.tee $l5
                          i32.store
                          local.get $l1
                          i32.const 1168
                          i32.add
                          local.get $l5
                          i32.store
                          local.get $p0
                          i32.const 1
                          i32.add
                          local.tee $p0
                          i32.const 32
                          i32.ne
                          br_if $L63
                        end
                        i32.const 1128
                        local.get $l4
                        i32.const 40
                        i32.sub
                        local.tee $p0
                        i32.const -8
                        local.get $l2
                        i32.sub
                        i32.const 7
                        i32.and
                        local.tee $l1
                        i32.sub
                        local.tee $l5
                        i32.store
                        i32.const 1140
                        local.get $l1
                        local.get $l2
                        i32.add
                        local.tee $l1
                        i32.store
                        local.get $l1
                        local.get $l5
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $p0
                        local.get $l2
                        i32.add
                        i32.const 40
                        i32.store offset=4
                        i32.const 1144
                        i32.const 1604
                        i32.load
                        i32.store
                        br $B5
                      end
                      local.get $l2
                      local.get $l3
                      i32.le_u
                      br_if $B6
                      local.get $l1
                      local.get $l3
                      i32.gt_u
                      br_if $B6
                      local.get $p0
                      i32.load offset=12
                      i32.const 8
                      i32.and
                      br_if $B6
                      local.get $p0
                      local.get $l4
                      local.get $l5
                      i32.add
                      i32.store offset=4
                      i32.const 1140
                      local.get $l3
                      i32.const -8
                      local.get $l3
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee $p0
                      i32.add
                      local.tee $l1
                      i32.store
                      i32.const 1128
                      i32.const 1128
                      i32.load
                      local.get $l4
                      i32.add
                      local.tee $l2
                      local.get $p0
                      i32.sub
                      local.tee $p0
                      i32.store
                      local.get $l1
                      local.get $p0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get $l2
                      local.get $l3
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 1144
                      i32.const 1604
                      i32.load
                      i32.store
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
                i32.const 1132
                i32.load
                local.get $l2
                i32.gt_u
                if $I64
                  i32.const 1132
                  local.get $l2
                  i32.store
                end
                local.get $l2
                local.get $l4
                i32.add
                local.set $l5
                i32.const 1564
                local.set $p0
                block $B65
                  loop $L66
                    local.get $l5
                    local.get $p0
                    i32.load
                    local.tee $l1
                    i32.ne
                    if $I67
                      local.get $p0
                      i32.load offset=8
                      local.tee $p0
                      br_if $L66
                      br $B65
                    end
                  end
                  local.get $p0
                  i32.load8_u offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if $B3
                end
                i32.const 1564
                local.set $p0
                loop $L68
                  block $B69
                    local.get $p0
                    i32.load
                    local.tee $l1
                    local.get $l3
                    i32.le_u
                    if $I70
                      local.get $l3
                      local.get $l1
                      local.get $p0
                      i32.load offset=4
                      i32.add
                      local.tee $l5
                      i32.lt_u
                      br_if $B69
                    end
                    local.get $p0
                    i32.load offset=8
                    local.set $p0
                    br $L68
                  end
                end
                i32.const 1128
                local.get $l4
                i32.const 40
                i32.sub
                local.tee $p0
                i32.const -8
                local.get $l2
                i32.sub
                i32.const 7
                i32.and
                local.tee $l1
                i32.sub
                local.tee $l7
                i32.store
                i32.const 1140
                local.get $l1
                local.get $l2
                i32.add
                local.tee $l1
                i32.store
                local.get $l1
                local.get $l7
                i32.const 1
                i32.or
                i32.store offset=4
                local.get $p0
                local.get $l2
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 1144
                i32.const 1604
                i32.load
                i32.store
                local.get $l3
                local.get $l5
                i32.const 39
                local.get $l5
                i32.sub
                i32.const 7
                i32.and
                i32.add
                i32.const 47
                i32.sub
                local.tee $p0
                local.get $p0
                local.get $l3
                i32.const 16
                i32.add
                i32.lt_u
                select
                local.tee $l1
                i32.const 27
                i32.store offset=4
                local.get $l1
                i32.const 1572
                i64.load align=4
                i64.store offset=16 align=4
                local.get $l1
                i32.const 1564
                i64.load align=4
                i64.store offset=8 align=4
                i32.const 1572
                local.get $l1
                i32.const 8
                i32.add
                i32.store
                i32.const 1568
                local.get $l4
                i32.store
                i32.const 1564
                local.get $l2
                i32.store
                i32.const 1576
                i32.const 0
                i32.store
                local.get $l1
                i32.const 24
                i32.add
                local.set $p0
                loop $L71
                  local.get $p0
                  i32.const 7
                  i32.store offset=4
                  local.get $p0
                  i32.const 8
                  i32.add
                  local.set $l2
                  local.get $p0
                  i32.const 4
                  i32.add
                  local.set $p0
                  local.get $l2
                  local.get $l5
                  i32.lt_u
                  br_if $L71
                end
                local.get $l1
                local.get $l3
                i32.eq
                br_if $B5
                local.get $l1
                local.get $l1
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                local.get $l3
                local.get $l1
                local.get $l3
                i32.sub
                local.tee $l2
                i32.const 1
                i32.or
                i32.store offset=4
                local.get $l1
                local.get $l2
                i32.store
                block $B72 (result i32)
                  local.get $l2
                  i32.const 255
                  i32.le_u
                  if $I73
                    local.get $l2
                    i32.const -8
                    i32.and
                    i32.const 1156
                    i32.add
                    local.set $p0
                    block $B74 (result i32)
                      i32.const 1116
                      i32.load
                      local.tee $l1
                      i32.const 1
                      local.get $l2
                      i32.const 3
                      i32.shr_u
                      i32.shl
                      local.tee $l2
                      i32.and
                      i32.eqz
                      if $I75
                        i32.const 1116
                        local.get $l1
                        local.get $l2
                        i32.or
                        i32.store
                        local.get $p0
                        br $B74
                      end
                      local.get $p0
                      i32.load offset=8
                    end
                    local.set $l1
                    local.get $p0
                    local.get $l3
                    i32.store offset=8
                    local.get $l1
                    local.get $l3
                    i32.store offset=12
                    i32.const 12
                    local.set $l2
                    i32.const 8
                    br $B72
                  end
                  i32.const 31
                  local.set $p0
                  local.get $l2
                  i32.const 16777215
                  i32.le_u
                  if $I76
                    local.get $l2
                    i32.const 38
                    local.get $l2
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
                  local.get $l3
                  local.get $p0
                  i32.store offset=28
                  local.get $l3
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get $p0
                  i32.const 2
                  i32.shl
                  i32.const 1420
                  i32.add
                  local.set $l1
                  block $B77
                    block $B78
                      i32.const 1120
                      i32.load
                      local.tee $l5
                      i32.const 1
                      local.get $p0
                      i32.shl
                      local.tee $l4
                      i32.and
                      i32.eqz
                      if $I79
                        i32.const 1120
                        local.get $l4
                        local.get $l5
                        i32.or
                        i32.store
                        local.get $l1
                        local.get $l3
                        i32.store
                        br $B78
                      end
                      local.get $l2
                      i32.const 25
                      local.get $p0
                      i32.const 1
                      i32.shr_u
                      i32.sub
                      i32.const 0
                      local.get $p0
                      i32.const 31
                      i32.ne
                      select
                      i32.shl
                      local.set $p0
                      local.get $l1
                      i32.load
                      local.set $l5
                      loop $L80
                        local.get $l5
                        local.tee $l1
                        i32.load offset=4
                        i32.const -8
                        i32.and
                        local.get $l2
                        i32.eq
                        br_if $B77
                        local.get $p0
                        i32.const 29
                        i32.shr_u
                        local.set $l5
                        local.get $p0
                        i32.const 1
                        i32.shl
                        local.set $p0
                        local.get $l1
                        local.get $l5
                        i32.const 4
                        i32.and
                        i32.add
                        local.tee $l4
                        i32.load offset=16
                        local.tee $l5
                        br_if $L80
                      end
                      local.get $l4
                      local.get $l3
                      i32.store offset=16
                    end
                    local.get $l3
                    local.get $l1
                    i32.store offset=24
                    i32.const 8
                    local.set $l2
                    local.get $l3
                    local.tee $l1
                    local.set $p0
                    i32.const 12
                    br $B72
                  end
                  local.get $l1
                  i32.load offset=8
                  local.tee $p0
                  local.get $l3
                  i32.store offset=12
                  local.get $l1
                  local.get $l3
                  i32.store offset=8
                  local.get $l3
                  local.get $p0
                  i32.store offset=8
                  i32.const 0
                  local.set $p0
                  i32.const 24
                  local.set $l2
                  i32.const 12
                end
                local.get $l3
                i32.add
                local.get $l1
                i32.store
                local.get $l2
                local.get $l3
                i32.add
                local.get $p0
                i32.store
              end
              i32.const 1128
              i32.load
              local.tee $p0
              local.get $l6
              i32.le_u
              br_if $B4
              i32.const 1128
              local.get $p0
              local.get $l6
              i32.sub
              local.tee $l1
              i32.store
              i32.const 1140
              i32.const 1140
              i32.load
              local.tee $p0
              local.get $l6
              i32.add
              local.tee $l2
              i32.store
              local.get $l2
              local.get $l1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $p0
              local.get $l6
              i32.const 3
              i32.or
              i32.store offset=4
              local.get $p0
              i32.const 8
              i32.add
              local.set $p0
              br $B0
            end
            i32.const 1112
            i32.const 48
            i32.store
            i32.const 0
            local.set $p0
            br $B0
          end
          local.get $p0
          local.get $l2
          i32.store
          local.get $p0
          local.get $p0
          i32.load offset=4
          local.get $l4
          i32.add
          i32.store offset=4
          local.get $l2
          i32.const -8
          local.get $l2
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee $l8
          local.get $l6
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $l1
          i32.const -8
          local.get $l1
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee $l4
          local.get $l6
          local.get $l8
          i32.add
          local.tee $l3
          i32.sub
          local.set $l7
          block $B81
            i32.const 1140
            i32.load
            local.get $l4
            i32.eq
            if $I82
              i32.const 1140
              local.get $l3
              i32.store
              i32.const 1128
              i32.const 1128
              i32.load
              local.get $l7
              i32.add
              local.tee $p0
              i32.store
              local.get $l3
              local.get $p0
              i32.const 1
              i32.or
              i32.store offset=4
              br $B81
            end
            i32.const 1136
            i32.load
            local.get $l4
            i32.eq
            if $I83
              i32.const 1136
              local.get $l3
              i32.store
              i32.const 1124
              i32.const 1124
              i32.load
              local.get $l7
              i32.add
              local.tee $p0
              i32.store
              local.get $l3
              local.get $p0
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $p0
              local.get $l3
              i32.add
              local.get $p0
              i32.store
              br $B81
            end
            local.get $l4
            i32.load offset=4
            local.tee $p0
            i32.const 3
            i32.and
            i32.const 1
            i32.eq
            if $I84
              local.get $p0
              i32.const -8
              i32.and
              local.set $l9
              local.get $l4
              i32.load offset=12
              local.set $l2
              block $B85
                local.get $p0
                i32.const 255
                i32.le_u
                if $I86
                  local.get $l4
                  i32.load offset=8
                  local.tee $l1
                  local.get $l2
                  i32.eq
                  if $I87
                    i32.const 1116
                    i32.const 1116
                    i32.load
                    i32.const -2
                    local.get $p0
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br $B85
                  end
                  local.get $l1
                  local.get $l2
                  i32.store offset=12
                  local.get $l2
                  local.get $l1
                  i32.store offset=8
                  br $B85
                end
                local.get $l4
                i32.load offset=24
                local.set $l6
                block $B88
                  local.get $l2
                  local.get $l4
                  i32.ne
                  if $I89
                    local.get $l4
                    i32.load offset=8
                    local.tee $p0
                    local.get $l2
                    i32.store offset=12
                    local.get $l2
                    local.get $p0
                    i32.store offset=8
                    br $B88
                  end
                  block $B90
                    local.get $l4
                    i32.load offset=20
                    local.tee $p0
                    if $I91 (result i32)
                      local.get $l4
                      i32.const 20
                      i32.add
                    else
                      local.get $l4
                      i32.load offset=16
                      local.tee $p0
                      i32.eqz
                      br_if $B90
                      local.get $l4
                      i32.const 16
                      i32.add
                    end
                    local.set $l1
                    loop $L92
                      local.get $l1
                      local.set $l5
                      local.get $p0
                      local.tee $l2
                      i32.const 20
                      i32.add
                      local.set $l1
                      local.get $p0
                      i32.load offset=20
                      local.tee $p0
                      br_if $L92
                      local.get $l2
                      i32.const 16
                      i32.add
                      local.set $l1
                      local.get $l2
                      i32.load offset=16
                      local.tee $p0
                      br_if $L92
                    end
                    local.get $l5
                    i32.const 0
                    i32.store
                    br $B88
                  end
                  i32.const 0
                  local.set $l2
                end
                local.get $l6
                i32.eqz
                br_if $B85
                block $B93
                  local.get $l4
                  i32.load offset=28
                  local.tee $p0
                  i32.const 2
                  i32.shl
                  i32.const 1420
                  i32.add
                  local.tee $l1
                  i32.load
                  local.get $l4
                  i32.eq
                  if $I94
                    local.get $l1
                    local.get $l2
                    i32.store
                    local.get $l2
                    br_if $B93
                    i32.const 1120
                    i32.const 1120
                    i32.load
                    i32.const -2
                    local.get $p0
                    i32.rotl
                    i32.and
                    i32.store
                    br $B85
                  end
                  block $B95
                    local.get $l4
                    local.get $l6
                    i32.load offset=16
                    i32.eq
                    if $I96
                      local.get $l6
                      local.get $l2
                      i32.store offset=16
                      br $B95
                    end
                    local.get $l6
                    local.get $l2
                    i32.store offset=20
                  end
                  local.get $l2
                  i32.eqz
                  br_if $B85
                end
                local.get $l2
                local.get $l6
                i32.store offset=24
                local.get $l4
                i32.load offset=16
                local.tee $p0
                if $I97
                  local.get $l2
                  local.get $p0
                  i32.store offset=16
                  local.get $p0
                  local.get $l2
                  i32.store offset=24
                end
                local.get $l4
                i32.load offset=20
                local.tee $p0
                i32.eqz
                br_if $B85
                local.get $l2
                local.get $p0
                i32.store offset=20
                local.get $p0
                local.get $l2
                i32.store offset=24
              end
              local.get $l7
              local.get $l9
              i32.add
              local.set $l7
              local.get $l4
              local.get $l9
              i32.add
              local.tee $l4
              i32.load offset=4
              local.set $p0
            end
            local.get $l4
            local.get $p0
            i32.const -2
            i32.and
            i32.store offset=4
            local.get $l3
            local.get $l7
            i32.const 1
            i32.or
            i32.store offset=4
            local.get $l3
            local.get $l7
            i32.add
            local.get $l7
            i32.store
            local.get $l7
            i32.const 255
            i32.le_u
            if $I98
              local.get $l7
              i32.const -8
              i32.and
              i32.const 1156
              i32.add
              local.set $p0
              block $B99 (result i32)
                i32.const 1116
                i32.load
                local.tee $l1
                i32.const 1
                local.get $l7
                i32.const 3
                i32.shr_u
                i32.shl
                local.tee $l2
                i32.and
                i32.eqz
                if $I100
                  i32.const 1116
                  local.get $l1
                  local.get $l2
                  i32.or
                  i32.store
                  local.get $p0
                  br $B99
                end
                local.get $p0
                i32.load offset=8
              end
              local.set $l1
              local.get $p0
              local.get $l3
              i32.store offset=8
              local.get $l1
              local.get $l3
              i32.store offset=12
              local.get $l3
              local.get $p0
              i32.store offset=12
              local.get $l3
              local.get $l1
              i32.store offset=8
              br $B81
            end
            i32.const 31
            local.set $l2
            local.get $l7
            i32.const 16777215
            i32.le_u
            if $I101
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
              local.set $l2
            end
            local.get $l3
            local.get $l2
            i32.store offset=28
            local.get $l3
            i64.const 0
            i64.store offset=16 align=4
            local.get $l2
            i32.const 2
            i32.shl
            i32.const 1420
            i32.add
            local.set $p0
            block $B102
              block $B103
                i32.const 1120
                i32.load
                local.tee $l1
                i32.const 1
                local.get $l2
                i32.shl
                local.tee $l5
                i32.and
                i32.eqz
                if $I104
                  i32.const 1120
                  local.get $l1
                  local.get $l5
                  i32.or
                  i32.store
                  local.get $p0
                  local.get $l3
                  i32.store
                  br $B103
                end
                local.get $l7
                i32.const 25
                local.get $l2
                i32.const 1
                i32.shr_u
                i32.sub
                i32.const 0
                local.get $l2
                i32.const 31
                i32.ne
                select
                i32.shl
                local.set $l2
                local.get $p0
                i32.load
                local.set $l1
                loop $L105
                  local.get $l1
                  local.tee $p0
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.get $l7
                  i32.eq
                  br_if $B102
                  local.get $l2
                  i32.const 29
                  i32.shr_u
                  local.set $l1
                  local.get $l2
                  i32.const 1
                  i32.shl
                  local.set $l2
                  local.get $p0
                  local.get $l1
                  i32.const 4
                  i32.and
                  i32.add
                  local.tee $l5
                  i32.load offset=16
                  local.tee $l1
                  br_if $L105
                end
                local.get $l5
                local.get $l3
                i32.store offset=16
              end
              local.get $l3
              local.get $p0
              i32.store offset=24
              local.get $l3
              local.get $l3
              i32.store offset=12
              local.get $l3
              local.get $l3
              i32.store offset=8
              br $B81
            end
            local.get $p0
            i32.load offset=8
            local.tee $l1
            local.get $l3
            i32.store offset=12
            local.get $p0
            local.get $l3
            i32.store offset=8
            local.get $l3
            i32.const 0
            i32.store offset=24
            local.get $l3
            local.get $p0
            i32.store offset=12
            local.get $l3
            local.get $l1
            i32.store offset=8
          end
          local.get $l8
          i32.const 8
          i32.add
          local.set $p0
          br $B0
        end
        block $B106
          local.get $l8
          i32.eqz
          br_if $B106
          block $B107
            local.get $l5
            i32.load offset=28
            local.tee $l1
            i32.const 2
            i32.shl
            i32.const 1420
            i32.add
            local.tee $l2
            i32.load
            local.get $l5
            i32.eq
            if $I108
              local.get $l2
              local.get $p0
              i32.store
              local.get $p0
              br_if $B107
              i32.const 1120
              local.get $l7
              i32.const -2
              local.get $l1
              i32.rotl
              i32.and
              local.tee $l7
              i32.store
              br $B106
            end
            block $B109
              local.get $l5
              local.get $l8
              i32.load offset=16
              i32.eq
              if $I110
                local.get $l8
                local.get $p0
                i32.store offset=16
                br $B109
              end
              local.get $l8
              local.get $p0
              i32.store offset=20
            end
            local.get $p0
            i32.eqz
            br_if $B106
          end
          local.get $p0
          local.get $l8
          i32.store offset=24
          local.get $l5
          i32.load offset=16
          local.tee $l1
          if $I111
            local.get $p0
            local.get $l1
            i32.store offset=16
            local.get $l1
            local.get $p0
            i32.store offset=24
          end
          local.get $l5
          i32.load offset=20
          local.tee $l1
          i32.eqz
          br_if $B106
          local.get $p0
          local.get $l1
          i32.store offset=20
          local.get $l1
          local.get $p0
          i32.store offset=24
        end
        block $B112
          local.get $l3
          i32.const 15
          i32.le_u
          if $I113
            local.get $l5
            local.get $l3
            local.get $l6
            i32.add
            local.tee $p0
            i32.const 3
            i32.or
            i32.store offset=4
            local.get $p0
            local.get $l5
            i32.add
            local.tee $p0
            local.get $p0
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br $B112
          end
          local.get $l5
          local.get $l6
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $l5
          local.get $l6
          i32.add
          local.tee $l4
          local.get $l3
          i32.const 1
          i32.or
          i32.store offset=4
          local.get $l3
          local.get $l4
          i32.add
          local.get $l3
          i32.store
          local.get $l3
          i32.const 255
          i32.le_u
          if $I114
            local.get $l3
            i32.const -8
            i32.and
            i32.const 1156
            i32.add
            local.set $p0
            block $B115 (result i32)
              i32.const 1116
              i32.load
              local.tee $l1
              i32.const 1
              local.get $l3
              i32.const 3
              i32.shr_u
              i32.shl
              local.tee $l2
              i32.and
              i32.eqz
              if $I116
                i32.const 1116
                local.get $l1
                local.get $l2
                i32.or
                i32.store
                local.get $p0
                br $B115
              end
              local.get $p0
              i32.load offset=8
            end
            local.set $l1
            local.get $p0
            local.get $l4
            i32.store offset=8
            local.get $l1
            local.get $l4
            i32.store offset=12
            local.get $l4
            local.get $p0
            i32.store offset=12
            local.get $l4
            local.get $l1
            i32.store offset=8
            br $B112
          end
          i32.const 31
          local.set $p0
          local.get $l3
          i32.const 16777215
          i32.le_u
          if $I117
            local.get $l3
            i32.const 38
            local.get $l3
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
          i32.const 1420
          i32.add
          local.set $l1
          block $B118
            block $B119
              local.get $l7
              i32.const 1
              local.get $p0
              i32.shl
              local.tee $l2
              i32.and
              i32.eqz
              if $I120
                i32.const 1120
                local.get $l2
                local.get $l7
                i32.or
                i32.store
                local.get $l1
                local.get $l4
                i32.store
                local.get $l4
                local.get $l1
                i32.store offset=24
                br $B119
              end
              local.get $l3
              i32.const 25
              local.get $p0
              i32.const 1
              i32.shr_u
              i32.sub
              i32.const 0
              local.get $p0
              i32.const 31
              i32.ne
              select
              i32.shl
              local.set $p0
              local.get $l1
              i32.load
              local.set $l1
              loop $L121
                local.get $l1
                local.tee $l2
                i32.load offset=4
                i32.const -8
                i32.and
                local.get $l3
                i32.eq
                br_if $B118
                local.get $p0
                i32.const 29
                i32.shr_u
                local.set $l1
                local.get $p0
                i32.const 1
                i32.shl
                local.set $p0
                local.get $l2
                local.get $l1
                i32.const 4
                i32.and
                i32.add
                local.tee $l7
                i32.load offset=16
                local.tee $l1
                br_if $L121
              end
              local.get $l7
              local.get $l4
              i32.store offset=16
              local.get $l4
              local.get $l2
              i32.store offset=24
            end
            local.get $l4
            local.get $l4
            i32.store offset=12
            local.get $l4
            local.get $l4
            i32.store offset=8
            br $B112
          end
          local.get $l2
          i32.load offset=8
          local.tee $p0
          local.get $l4
          i32.store offset=12
          local.get $l2
          local.get $l4
          i32.store offset=8
          local.get $l4
          i32.const 0
          i32.store offset=24
          local.get $l4
          local.get $l2
          i32.store offset=12
          local.get $l4
          local.get $p0
          i32.store offset=8
        end
        local.get $l5
        i32.const 8
        i32.add
        local.set $p0
        br $B0
      end
      block $B122
        local.get $l9
        i32.eqz
        br_if $B122
        block $B123
          local.get $l2
          i32.load offset=28
          local.tee $l1
          i32.const 2
          i32.shl
          i32.const 1420
          i32.add
          local.tee $l5
          i32.load
          local.get $l2
          i32.eq
          if $I124
            local.get $l5
            local.get $p0
            i32.store
            local.get $p0
            br_if $B123
            i32.const 1120
            local.get $l11
            i32.const -2
            local.get $l1
            i32.rotl
            i32.and
            i32.store
            br $B122
          end
          block $B125
            local.get $l2
            local.get $l9
            i32.load offset=16
            i32.eq
            if $I126
              local.get $l9
              local.get $p0
              i32.store offset=16
              br $B125
            end
            local.get $l9
            local.get $p0
            i32.store offset=20
          end
          local.get $p0
          i32.eqz
          br_if $B122
        end
        local.get $p0
        local.get $l9
        i32.store offset=24
        local.get $l2
        i32.load offset=16
        local.tee $l1
        if $I127
          local.get $p0
          local.get $l1
          i32.store offset=16
          local.get $l1
          local.get $p0
          i32.store offset=24
        end
        local.get $l2
        i32.load offset=20
        local.tee $l1
        i32.eqz
        br_if $B122
        local.get $p0
        local.get $l1
        i32.store offset=20
        local.get $l1
        local.get $p0
        i32.store offset=24
      end
      block $B128
        local.get $l3
        i32.const 15
        i32.le_u
        if $I129
          local.get $l2
          local.get $l3
          local.get $l6
          i32.add
          local.tee $p0
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $p0
          local.get $l2
          i32.add
          local.tee $p0
          local.get $p0
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          br $B128
        end
        local.get $l2
        local.get $l6
        i32.const 3
        i32.or
        i32.store offset=4
        local.get $l2
        local.get $l6
        i32.add
        local.tee $l5
        local.get $l3
        i32.const 1
        i32.or
        i32.store offset=4
        local.get $l3
        local.get $l5
        i32.add
        local.get $l3
        i32.store
        local.get $l8
        if $I130
          local.get $l8
          i32.const -8
          i32.and
          i32.const 1156
          i32.add
          local.set $p0
          i32.const 1136
          i32.load
          local.set $l1
          block $B131 (result i32)
            i32.const 1
            local.get $l8
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee $l7
            local.get $l4
            i32.and
            i32.eqz
            if $I132
              i32.const 1116
              local.get $l4
              local.get $l7
              i32.or
              i32.store
              local.get $p0
              br $B131
            end
            local.get $p0
            i32.load offset=8
          end
          local.set $l4
          local.get $p0
          local.get $l1
          i32.store offset=8
          local.get $l4
          local.get $l1
          i32.store offset=12
          local.get $l1
          local.get $p0
          i32.store offset=12
          local.get $l1
          local.get $l4
          i32.store offset=8
        end
        i32.const 1136
        local.get $l5
        i32.store
        i32.const 1124
        local.get $l3
        i32.store
      end
      local.get $l2
      i32.const 8
      i32.add
      local.set $p0
    end
    local.get $l10
    i32.const 16
    i32.add
    global.set $g0
    local.get $p0)
  (func $f8 (type $t1) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    i32.const 1108
    i32.load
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
      local.get $l2
      i32.const 0
      local.get $p0
      local.get $l1
      i32.le_u
      select
      i32.eqz
      if $I1
        local.get $p0
        memory.size
        i32.const 16
        i32.shl
        i32.le_u
        br_if $B0
      end
      i32.const 1112
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 1108
    local.get $p0
    i32.store
    local.get $l1)
  (func $_emscripten_stack_restore (type $t6) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t7) (result i32)
    global.get $g0)
  (table $__indirect_function_table 2 2 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 67152))
  (global $__heap_base i32 (i32.const 67152))
  (export "memory" (memory 0))
  (export "eval_chacha20" (func $eval_chacha20))
  (export "__indirect_function_table" (table 0))
  (export "malloc" (func $malloc))
  (export "__heap_base" (global 1))
  (export "_emscripten_stack_restore" (func $_emscripten_stack_restore))
  (export "emscripten_stack_get_current" (func $emscripten_stack_get_current))
  (elem $e0 (i32.const 1) func $f6)
  (data $d0 (i32.const 1024) "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB\de\ad\be\ef\de\ad\be\ef\de\ad\be\ef\00\00\00\00\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\01")
  (data $d1 (i32.const 1108) "P\06\01"))
