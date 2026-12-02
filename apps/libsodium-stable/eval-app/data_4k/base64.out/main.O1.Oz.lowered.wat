(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func))
  (type $t2 (func (param i32)))
  (type $t3 (func (result i32)))
  (type $t4 (func (param i32 i32) (result i32)))
  (func $f0 (type $t1)
    (local $l0 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l0
    global.set $g0
    local.get $l0
    i32.const 272
    i32.load
    i32.store offset=12
    local.get $l0
    i32.load offset=12
    if $I0
      local.get $l0
      i32.load offset=12
      call_indirect $__indirect_function_table (type $t1)
    end
    unreachable)
  (func $f1 (type $t2) (param $p0 i32)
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
    i32.load offset=12
    i32.const -7
    i32.and
    i32.const 1
    i32.ne
    if $I0
      call $f0
      unreachable
    end
    local.get $l1
    i32.const 16
    i32.add
    global.set $g0)
  (func $f2 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
    i32.const 0
    local.get $l1
    i32.load offset=12
    i32.const 63
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.const 255
    i32.xor
    i32.const 95
    i32.and
    i32.const 0
    local.get $l1
    i32.load offset=12
    i32.const 62
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.const 255
    i32.xor
    i32.const 45
    i32.and
    local.get $l1
    i32.load offset=12
    i32.const 26
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee $p0
    local.get $l1
    i32.load offset=12
    i32.const 65
    i32.add
    i32.and
    local.get $l1
    i32.load offset=12
    i32.const 71
    i32.add
    local.get $p0
    i32.const 255
    i32.xor
    local.get $l1
    i32.load offset=12
    i32.const 52
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee $p0
    i32.and
    i32.and
    i32.or
    local.get $l1
    i32.load offset=12
    i32.const 4
    i32.sub
    local.get $l1
    i32.load offset=12
    i32.const 62
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get $p0
    i32.const 255
    i32.xor
    i32.and
    i32.and
    i32.or
    i32.or
    i32.or
    return)
  (func $f3 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
    i32.const 0
    local.get $l1
    i32.load offset=12
    i32.const 63
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.const 255
    i32.xor
    i32.const 47
    i32.and
    i32.const 0
    local.get $l1
    i32.load offset=12
    i32.const 62
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.const 255
    i32.xor
    i32.const 43
    i32.and
    local.get $l1
    i32.load offset=12
    i32.const 26
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee $p0
    local.get $l1
    i32.load offset=12
    i32.const 65
    i32.add
    i32.and
    local.get $l1
    i32.load offset=12
    i32.const 71
    i32.add
    local.get $p0
    i32.const 255
    i32.xor
    local.get $l1
    i32.load offset=12
    i32.const 52
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee $p0
    i32.and
    i32.and
    i32.or
    local.get $l1
    i32.load offset=12
    i32.const 4
    i32.sub
    local.get $l1
    i32.load offset=12
    i32.const 62
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get $p0
    i32.const 255
    i32.xor
    i32.and
    i32.and
    i32.or
    i32.or
    i32.or
    return)
  (func $entry (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    global.get $g0
    i32.const 80
    i32.sub
    local.tee $l5
    global.set $g0
    i32.const 1234567789
    local.set $l6
    block $B0
      local.get $p0
      i32.const 0
      i32.le_s
      br_if $B0
      loop $L1
        global.get $g0
        i32.const -64
        i32.add
        local.tee $l1
        global.set $g0
        local.get $l1
        local.get $l5
        i32.const 48
        i32.add
        i32.store offset=56
        local.get $l1
        i32.const 32
        i32.store offset=52
        local.get $l1
        i32.const 256
        i32.store offset=48
        local.get $l1
        i32.const 16
        i32.store offset=44
        local.get $l1
        i32.const 1
        i32.store offset=40
        local.get $l1
        i32.const 0
        i32.store offset=36
        local.get $l1
        i32.const 0
        i32.store offset=28
        local.get $l1
        i32.const 0
        i32.store offset=24
        local.get $l1
        i32.const 0
        i32.store offset=12
        local.get $l1
        i32.load offset=40
        call $f1
        local.get $l1
        local.get $l1
        i32.load offset=44
        i32.const 3
        i32.div_u
        i32.store offset=20
        local.get $l1
        local.get $l1
        i32.load offset=44
        local.get $l1
        i32.load offset=20
        i32.const 3
        i32.mul
        i32.sub
        i32.store offset=16
        local.get $l1
        local.get $l1
        i32.load offset=20
        i32.const 2
        i32.shl
        i32.store offset=32
        local.get $l1
        i32.load offset=16
        if $I2
          block $B3
            local.get $l1
            i32.load offset=40
            i32.const 2
            i32.and
            i32.eqz
            if $I4
              local.get $l1
              local.get $l1
              i32.load offset=32
              i32.const 4
              i32.add
              i32.store offset=32
              br $B3
            end
            local.get $l1
            local.get $l1
            i32.load offset=32
            local.get $l1
            i32.load offset=16
            i32.const 1
            i32.shr_u
            i32.const 2
            i32.add
            i32.add
            i32.store offset=32
          end
        end
        local.get $l1
        i32.load offset=52
        local.get $l1
        i32.load offset=32
        i32.le_u
        if $I5
          call $f0
          unreachable
        end
        block $B6
          local.get $l1
          i32.load offset=40
          i32.const 4
          i32.and
          if $I7
            loop $L8
              local.get $l1
              i32.load offset=24
              local.get $l1
              i32.load offset=44
              i32.lt_u
              if $I9
                local.get $l1
                i32.load offset=12
                i32.const 8
                i32.shl
                local.set $l2
                local.get $l1
                i32.load offset=48
                local.set $l3
                local.get $l1
                local.get $l1
                i32.load offset=24
                local.tee $l4
                i32.const 1
                i32.add
                i32.store offset=24
                local.get $l1
                local.get $l3
                local.get $l4
                i32.add
                i32.load8_u
                local.get $l2
                i32.add
                i32.store offset=12
                local.get $l1
                local.get $l1
                i32.load offset=36
                i32.const 8
                i32.add
                i32.store offset=36
                loop $L10
                  local.get $l1
                  i32.load offset=36
                  i32.const 6
                  i32.ge_u
                  if $I11
                    local.get $l1
                    local.get $l1
                    i32.load offset=36
                    i32.const 6
                    i32.sub
                    i32.store offset=36
                    local.get $l1
                    i32.load offset=12
                    local.get $l1
                    i32.load offset=36
                    i32.shr_u
                    i32.const 63
                    i32.and
                    call $f2
                    local.set $l2
                    local.get $l1
                    i32.load offset=56
                    local.set $l3
                    local.get $l1
                    local.get $l1
                    i32.load offset=28
                    local.tee $l4
                    i32.const 1
                    i32.add
                    i32.store offset=28
                    local.get $l3
                    local.get $l4
                    i32.add
                    local.get $l2
                    i32.store8
                    br $L10
                  end
                end
                br $L8
              end
            end
            local.get $l1
            i32.load offset=36
            if $I12
              local.get $l1
              i32.load offset=12
              i32.const 6
              local.get $l1
              i32.load offset=36
              i32.sub
              i32.shl
              i32.const 63
              i32.and
              call $f2
              local.set $l2
              local.get $l1
              i32.load offset=56
              local.set $l3
              local.get $l1
              local.get $l1
              i32.load offset=28
              local.tee $l4
              i32.const 1
              i32.add
              i32.store offset=28
              local.get $l3
              local.get $l4
              i32.add
              local.get $l2
              i32.store8
            end
            br $B6
          end
          loop $L13
            local.get $l1
            i32.load offset=24
            local.get $l1
            i32.load offset=44
            i32.lt_u
            if $I14
              local.get $l1
              i32.load offset=12
              i32.const 8
              i32.shl
              local.set $l2
              local.get $l1
              i32.load offset=48
              local.set $l3
              local.get $l1
              local.get $l1
              i32.load offset=24
              local.tee $l4
              i32.const 1
              i32.add
              i32.store offset=24
              local.get $l1
              local.get $l3
              local.get $l4
              i32.add
              i32.load8_u
              local.get $l2
              i32.add
              i32.store offset=12
              local.get $l1
              local.get $l1
              i32.load offset=36
              i32.const 8
              i32.add
              i32.store offset=36
              loop $L15
                local.get $l1
                i32.load offset=36
                i32.const 6
                i32.ge_u
                if $I16
                  local.get $l1
                  local.get $l1
                  i32.load offset=36
                  i32.const 6
                  i32.sub
                  i32.store offset=36
                  local.get $l1
                  i32.load offset=12
                  local.get $l1
                  i32.load offset=36
                  i32.shr_u
                  i32.const 63
                  i32.and
                  call $f3
                  local.set $l2
                  local.get $l1
                  i32.load offset=56
                  local.set $l3
                  local.get $l1
                  local.get $l1
                  i32.load offset=28
                  local.tee $l4
                  i32.const 1
                  i32.add
                  i32.store offset=28
                  local.get $l3
                  local.get $l4
                  i32.add
                  local.get $l2
                  i32.store8
                  br $L15
                end
              end
              br $L13
            end
          end
          local.get $l1
          i32.load offset=36
          if $I17
            local.get $l1
            i32.load offset=12
            i32.const 6
            local.get $l1
            i32.load offset=36
            i32.sub
            i32.shl
            i32.const 63
            i32.and
            call $f3
            local.set $l2
            local.get $l1
            i32.load offset=56
            local.set $l3
            local.get $l1
            local.get $l1
            i32.load offset=28
            local.tee $l4
            i32.const 1
            i32.add
            i32.store offset=28
            local.get $l3
            local.get $l4
            i32.add
            local.get $l2
            i32.store8
          end
        end
        block $B18
          local.get $l1
          i32.load offset=28
          local.get $l1
          i32.load offset=32
          i32.gt_u
          if $I19
            local.get $l1
            i32.const 0
            i32.store offset=60
            br $B18
          end
          loop $L20
            local.get $l1
            i32.load offset=28
            local.get $l1
            i32.load offset=32
            i32.lt_u
            if $I21
              local.get $l1
              i32.load offset=56
              local.set $l2
              local.get $l1
              local.get $l1
              i32.load offset=28
              local.tee $l3
              i32.const 1
              i32.add
              i32.store offset=28
              local.get $l2
              local.get $l3
              i32.add
              i32.const 61
              i32.store8
              br $L20
            end
          end
          loop $L22
            local.get $l1
            i32.load offset=56
            local.set $l2
            local.get $l1
            local.get $l1
            i32.load offset=28
            local.tee $l3
            i32.const 1
            i32.add
            i32.store offset=28
            local.get $l2
            local.get $l3
            i32.add
            i32.const 0
            i32.store8
            local.get $l1
            i32.load offset=28
            local.get $l1
            i32.load offset=52
            i32.lt_u
            br_if $L22
          end
          local.get $l1
          local.get $l1
          i32.load offset=56
          i32.store offset=60
        end
        local.get $l1
        i32.load offset=60
        local.set $l2
        local.get $l1
        i32.const -64
        i32.sub
        global.set $g0
        local.get $l2
        i32.eqz
        if $I23
          i32.const -1
          local.set $l6
          br $B0
        end
        global.get $g0
        i32.const -64
        i32.add
        local.tee $l1
        global.set $g0
        local.get $l1
        local.get $l5
        i32.const 16
        i32.add
        i32.store offset=60
        local.get $l1
        i32.const 32
        i32.store offset=56
        local.get $l1
        local.get $l5
        i32.const 48
        i32.add
        i32.store offset=52
        local.get $l1
        i32.const 32
        i32.store offset=48
        local.get $l1
        i32.const 0
        i32.store offset=44
        local.get $l1
        local.get $l5
        i32.const 12
        i32.add
        i32.store offset=40
        local.get $l1
        local.get $l5
        i32.const 8
        i32.add
        i32.store offset=36
        local.get $l1
        i32.const 1
        i32.store offset=32
        local.get $l1
        i32.const 0
        i32.store offset=28
        local.get $l1
        i32.const 0
        i32.store offset=24
        local.get $l1
        i32.const 0
        i32.store offset=20
        local.get $l1
        i32.const 0
        i32.store offset=12
        local.get $l1
        i32.const 0
        i32.store offset=8
        local.get $l1
        i32.load offset=32
        call $f1
        local.get $l1
        local.get $l1
        i32.load offset=32
        i32.const 4
        i32.and
        i32.store offset=16
        loop $L24
          block $B25
            local.get $l1
            i32.load offset=24
            local.get $l1
            i32.load offset=48
            i32.ge_u
            br_if $B25
            local.get $l1
            local.get $l1
            i32.load offset=52
            local.get $l1
            i32.load offset=24
            i32.add
            i32.load8_u
            i32.store8 offset=3
            block $B26
              local.get $l1
              i32.load offset=16
              if $I27
                global.get $g0
                i32.const 16
                i32.sub
                local.tee $l2
                local.get $l1
                i32.load8_s offset=3
                i32.store offset=12
                local.get $l2
                i32.const 0
                local.get $l2
                i32.load offset=12
                i32.const 95
                i32.xor
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 63
                i32.and
                i32.const 0
                local.get $l2
                i32.load offset=12
                i32.const 45
                i32.xor
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 62
                i32.and
                local.get $l2
                i32.load offset=12
                i32.const 4
                i32.add
                local.get $l2
                i32.load offset=12
                i32.const 48
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 57
                local.get $l2
                i32.load offset=12
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.and
                i32.and
                local.get $l2
                i32.load offset=12
                i32.const 65
                i32.sub
                local.tee $l3
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 90
                local.get $l2
                i32.load offset=12
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.and
                local.get $l3
                i32.and
                local.get $l2
                i32.load offset=12
                i32.const 71
                i32.sub
                local.get $l2
                i32.load offset=12
                i32.const 97
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 122
                local.get $l2
                i32.load offset=12
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.and
                i32.and
                i32.or
                i32.or
                i32.or
                i32.or
                i32.store offset=8
                br $B26
              end
              global.get $g0
              i32.const 16
              i32.sub
              local.tee $l2
              local.get $l1
              i32.load8_s offset=3
              i32.store offset=12
              local.get $l2
              i32.const 0
              local.get $l2
              i32.load offset=12
              i32.const 47
              i32.xor
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 63
              i32.and
              i32.const 0
              local.get $l2
              i32.load offset=12
              i32.const 43
              i32.xor
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 62
              i32.and
              local.get $l2
              i32.load offset=12
              i32.const 4
              i32.add
              local.get $l2
              i32.load offset=12
              i32.const 48
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 57
              local.get $l2
              i32.load offset=12
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.and
              i32.and
              local.get $l2
              i32.load offset=12
              i32.const 65
              i32.sub
              local.tee $l3
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 90
              local.get $l2
              i32.load offset=12
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.and
              local.get $l3
              i32.and
              local.get $l2
              i32.load offset=12
              i32.const 71
              i32.sub
              local.get $l2
              i32.load offset=12
              i32.const 97
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 122
              local.get $l2
              i32.load offset=12
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.and
              i32.and
              i32.or
              i32.or
              i32.or
              i32.or
              i32.store offset=8
            end
            local.get $l1
            local.get $l2
            i32.load offset=8
            i32.const 0
            local.get $l2
            i32.load offset=12
            i32.const 65
            i32.xor
            i32.sub
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 0
            local.get $l2
            i32.load offset=8
            i32.sub
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 255
            i32.xor
            i32.and
            i32.or
            i32.store offset=4
            local.get $l1
            i32.load offset=4
            i32.const 255
            i32.eq
            if $I28
              local.get $l1
              i32.load offset=44
              i32.eqz
              br_if $B25
              local.get $l1
              i32.load offset=44
              local.get $l1
              i32.load8_s offset=3
              call $f6
              i32.eqz
              br_if $B25
              local.get $l1
              local.get $l1
              i32.load offset=24
              i32.const 1
              i32.add
              i32.store offset=24
              br $L24
            end
            local.get $l1
            local.get $l1
            i32.load offset=4
            local.get $l1
            i32.load offset=8
            i32.const 6
            i32.shl
            i32.add
            i32.store offset=8
            local.get $l1
            local.get $l1
            i32.load offset=28
            i32.const 6
            i32.add
            i32.store offset=28
            local.get $l1
            i32.load offset=28
            i32.const 8
            i32.ge_u
            if $I29
              local.get $l1
              local.get $l1
              i32.load offset=28
              i32.const 8
              i32.sub
              i32.store offset=28
              local.get $l1
              i32.load offset=20
              local.get $l1
              i32.load offset=56
              i32.ge_u
              if $I30
                i32.const 276
                i32.const 34
                i32.store
                local.get $l1
                i32.const -1
                i32.store offset=12
                br $B25
              end
              local.get $l1
              i32.load offset=8
              local.get $l1
              i32.load offset=28
              i32.shr_u
              i32.const 255
              i32.and
              local.set $l2
              local.get $l1
              i32.load offset=60
              local.set $l3
              local.get $l1
              local.get $l1
              i32.load offset=20
              local.tee $l4
              i32.const 1
              i32.add
              i32.store offset=20
              local.get $l3
              local.get $l4
              i32.add
              local.get $l2
              i32.store8
            end
            local.get $l1
            local.get $l1
            i32.load offset=24
            i32.const 1
            i32.add
            i32.store offset=24
            br $L24
          end
        end
        block $B31
          block $B32
            local.get $l1
            i32.load offset=28
            i32.const 4
            i32.le_u
            if $I33
              local.get $l1
              i32.load offset=8
              i32.const 1
              local.get $l1
              i32.load offset=28
              i32.shl
              i32.const 1
              i32.sub
              i32.and
              i32.eqz
              br_if $B32
            end
            local.get $l1
            i32.const -1
            i32.store offset=12
            br $B31
          end
          block $B34
            local.get $l1
            i32.load offset=12
            br_if $B34
            local.get $l1
            i32.load offset=32
            i32.const 2
            i32.and
            br_if $B34
            local.get $l1
            i32.load offset=52
            local.set $l3
            local.get $l1
            i32.load offset=48
            local.set $l4
            local.get $l1
            i32.load offset=44
            local.set $l7
            local.get $l1
            i32.load offset=28
            i32.const 1
            i32.shr_u
            local.set $l8
            global.get $g0
            i32.const 32
            i32.sub
            local.tee $l2
            global.set $g0
            local.get $l2
            local.get $l3
            i32.store offset=24
            local.get $l2
            local.get $l4
            i32.store offset=20
            local.get $l2
            local.get $l1
            i32.const 24
            i32.add
            i32.store offset=16
            local.get $l2
            local.get $l7
            i32.store offset=12
            local.get $l2
            local.get $l8
            i32.store offset=8
            block $B35
              loop $L36
                local.get $l2
                i32.load offset=8
                if $I37
                  local.get $l2
                  i32.load offset=16
                  i32.load
                  local.get $l2
                  i32.load offset=20
                  i32.ge_u
                  if $I38
                    i32.const 276
                    i32.const 34
                    i32.store
                    local.get $l2
                    i32.const -1
                    i32.store offset=28
                    br $B35
                  end
                  local.get $l2
                  local.get $l2
                  i32.load offset=24
                  local.get $l2
                  i32.load offset=16
                  i32.load
                  i32.add
                  i32.load8_s
                  i32.store offset=4
                  block $B39
                    local.get $l2
                    i32.load offset=4
                    i32.const 61
                    i32.eq
                    if $I40
                      local.get $l2
                      local.get $l2
                      i32.load offset=8
                      i32.const 1
                      i32.sub
                      i32.store offset=8
                      br $B39
                    end
                    block $B41
                      local.get $l2
                      i32.load offset=12
                      if $I42
                        local.get $l2
                        i32.load offset=12
                        local.get $l2
                        i32.load offset=4
                        call $f6
                        br_if $B41
                      end
                      i32.const 276
                      i32.const 22
                      i32.store
                      local.get $l2
                      i32.const -1
                      i32.store offset=28
                      br $B35
                    end
                  end
                  local.get $l2
                  i32.load offset=16
                  local.tee $l3
                  local.get $l3
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br $L36
                end
              end
              local.get $l2
              i32.const 0
              i32.store offset=28
            end
            local.get $l2
            i32.load offset=28
            local.set $l3
            local.get $l2
            i32.const 32
            i32.add
            global.set $g0
            local.get $l1
            local.get $l3
            i32.store offset=12
          end
        end
        block $B43
          local.get $l1
          i32.load offset=12
          if $I44
            local.get $l1
            i32.const 0
            i32.store offset=20
            br $B43
          end
          local.get $l1
          i32.load offset=44
          if $I45
            loop $L46
              local.get $l1
              i32.load offset=24
              local.get $l1
              i32.load offset=48
              i32.lt_u
              if $I47 (result i32)
                local.get $l1
                i32.load offset=44
                local.get $l1
                i32.load offset=52
                local.get $l1
                i32.load offset=24
                i32.add
                i32.load8_s
                call $f6
                i32.const 0
                i32.ne
              else
                i32.const 0
              end
              i32.const 1
              i32.and
              if $I48
                local.get $l1
                local.get $l1
                i32.load offset=24
                i32.const 1
                i32.add
                i32.store offset=24
                br $L46
              end
            end
          end
        end
        block $B49
          local.get $l1
          i32.load offset=36
          if $I50
            local.get $l1
            i32.load offset=36
            local.get $l1
            i32.load offset=52
            local.get $l1
            i32.load offset=24
            i32.add
            i32.store
            br $B49
          end
          local.get $l1
          i32.load offset=24
          local.get $l1
          i32.load offset=48
          i32.ne
          if $I51
            i32.const 276
            i32.const 22
            i32.store
            local.get $l1
            i32.const -1
            i32.store offset=12
          end
        end
        local.get $l1
        i32.load offset=40
        if $I52
          local.get $l1
          i32.load offset=40
          local.get $l1
          i32.load offset=20
          i32.store
        end
        local.get $l1
        i32.load offset=12
        local.set $l2
        local.get $l1
        i32.const -64
        i32.sub
        global.set $g0
        local.get $l2
        if $I53
          i32.const -3
          local.set $l6
          br $B0
        end
        local.get $l5
        i32.load offset=12
        i32.const 16
        i32.eq
        if $I54
          local.get $l9
          i32.const 1
          i32.add
          local.tee $l9
          local.get $p0
          i32.eq
          br_if $B0
          br $L1
        end
      end
      i32.const -4
      local.set $l6
    end
    local.get $l5
    i32.const 80
    i32.add
    global.set $g0
    local.get $l6
    return)
  (func $__errno_location (type $t3) (result i32)
    i32.const 276
    return)
  (func $f6 (type $t4) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32)
    block $B0 (result i32)
      block $B1
        local.get $p1
        i32.const 255
        i32.and
        local.tee $l3
        if $I2
          local.get $p0
          i32.const 3
          i32.and
          if $I3
            loop $L4
              local.get $p0
              i32.load8_u
              local.tee $l2
              i32.eqz
              local.get $l2
              local.get $p1
              i32.const 255
              i32.and
              i32.eq
              i32.or
              br_if $B1
              local.get $p0
              i32.const 1
              i32.add
              local.tee $p0
              i32.const 3
              i32.and
              br_if $L4
            end
          end
          block $B5
            local.get $p0
            i32.load
            local.tee $l2
            i32.const -1
            i32.xor
            local.get $l2
            i32.const 16843009
            i32.sub
            i32.and
            i32.const -2139062144
            i32.and
            br_if $B5
            local.get $l3
            i32.const 16843009
            i32.mul
            local.set $l3
            loop $L6
              local.get $l2
              local.get $l3
              i32.xor
              local.tee $l2
              i32.const -1
              i32.xor
              local.get $l2
              i32.const 16843009
              i32.sub
              i32.and
              i32.const -2139062144
              i32.and
              br_if $B5
              local.get $p0
              i32.load offset=4
              local.set $l2
              local.get $p0
              i32.const 4
              i32.add
              local.set $p0
              local.get $l2
              i32.const 16843009
              i32.sub
              local.get $l2
              i32.const -1
              i32.xor
              i32.and
              i32.const -2139062144
              i32.and
              i32.eqz
              br_if $L6
            end
          end
          loop $L7
            local.get $p0
            local.tee $l2
            i32.load8_u
            local.tee $l3
            if $I8
              local.get $p0
              i32.const 1
              i32.add
              local.set $p0
              local.get $l3
              local.get $p1
              i32.const 255
              i32.and
              i32.ne
              br_if $L7
            end
          end
          local.get $l2
          br $B0
        end
        block $B9 (result i32)
          local.get $p0
          local.set $l2
          block $B10
            local.get $p0
            i32.const 3
            i32.and
            if $I11
              loop $L12
                local.get $l2
                i32.load8_u
                i32.eqz
                br_if $B10
                local.get $l2
                i32.const 1
                i32.add
                local.tee $l2
                i32.const 3
                i32.and
                br_if $L12
              end
            end
            loop $L13
              local.get $l2
              local.tee $l3
              i32.const 4
              i32.add
              local.set $l2
              local.get $l3
              i32.load
              local.tee $l4
              i32.const -1
              i32.xor
              local.get $l4
              i32.const 16843009
              i32.sub
              i32.and
              i32.const -2139062144
              i32.and
              i32.eqz
              br_if $L13
            end
            local.get $l3
            local.get $p0
            i32.sub
            local.tee $l2
            local.get $l4
            i32.const 255
            i32.and
            i32.eqz
            br_if $B9
            drop
            loop $L14
              local.get $l3
              i32.load8_u offset=1
              local.set $l4
              local.get $l3
              i32.const 1
              i32.add
              local.tee $l2
              local.set $l3
              local.get $l4
              br_if $L14
            end
          end
          local.get $l2
          local.get $p0
          i32.sub
        end
        local.get $p0
        i32.add
        br $B0
      end
      local.get $p0
    end
    local.tee $p0
    i32.const 0
    local.get $p0
    i32.load8_u
    local.get $p1
    i32.const 255
    i32.and
    i32.eq
    select
    return)
  (func $stackSave (type $t3) (result i32)
    global.get $g0
    return)
  (func $stackRestore (type $t2) (param $p0 i32)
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
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 4384))
  (global $g1 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__errno_location" (func $__errno_location))
  (export "__indirect_function_table" (table 0))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (data $d0 (i32.const 256) "\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f\10"))
