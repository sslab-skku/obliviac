(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func (result i32)))
  (type $t2 (func (param i32) (result i64)))
  (type $t3 (func (param i64 i32) (result i64)))
  (type $t4 (func (param i32)))
  (func $1 (type $t2) (param $p0 i32) (result i64)
    (local $l1 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l1
    local.get $p0
    i32.store offset=12
    local.get $l1
    local.get $l1
    i32.load offset=12
    i64.load align=1
    i64.store align=1
    local.get $l1
    i64.load)
  (func $2 (type $t3) (param $p0 i64) (param $p1 i32) (result i64)
    (local $l2 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    local.get $p0
    i64.store offset=8
    local.get $l2
    local.get $p1
    i32.store offset=4
    local.get $l2
    i64.load offset=8
    local.get $l2
    i64.load32_u offset=4
    i64.shl
    local.get $l2
    i64.load offset=8
    i32.const 64
    local.get $l2
    i32.load offset=4
    i32.sub
    i64.extend_i32_u
    i64.shr_u
    i64.or)
  (func $4 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i64)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    local.get $l2
    i32.const 0
    i32.store8 offset=15
    i32.const 1234567789
    local.set $l4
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
        local.get $l2
        i32.const 7
        i32.add
        i32.store offset=92
        local.get $l1
        local.get $l2
        i32.const 15
        i32.add
        i32.store offset=88
        local.get $l1
        i64.const 1
        i64.store offset=80
        local.get $l1
        i32.const 256
        i32.store offset=76
        local.get $l1
        i64.const 8317987319222330741
        i64.store offset=64
        local.get $l1
        i64.const 7237128888997146477
        i64.store offset=56
        local.get $l1
        i64.const 7816392313619706465
        i64.store offset=48
        local.get $l1
        i64.const 8387220255154660723
        i64.store offset=40
        local.get $l1
        local.get $l1
        i32.load offset=76
        call $1
        i64.store offset=24
        local.get $l1
        local.get $l1
        i32.load offset=76
        i32.const 8
        i32.add
        call $1
        i64.store offset=16
        local.get $l1
        local.get $l1
        i32.load offset=88
        local.get $l1
        i64.load offset=80
        i32.wrap_i64
        i32.add
        local.get $l1
        i64.load offset=80
        i64.const 7
        i64.and
        i32.wrap_i64
        i32.sub
        i32.store offset=4
        local.get $l1
        local.get $l1
        i64.load offset=80
        i64.const 7
        i64.and
        i64.store32
        local.get $l1
        local.get $l1
        i64.load offset=80
        i64.const 56
        i64.shl
        i64.store offset=32
        local.get $l1
        local.get $l1
        i64.load offset=16
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=24
        local.get $l1
        i64.load offset=48
        i64.xor
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=16
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=24
        local.get $l1
        i64.load offset=64
        i64.xor
        i64.store offset=64
        loop $L2
          local.get $l1
          i32.load offset=88
          local.get $l1
          i32.load offset=4
          i32.ne
          if $I3
            local.get $l1
            local.get $l1
            i32.load offset=88
            call $1
            i64.store offset=8
            local.get $l1
            local.get $l1
            i64.load offset=8
            local.get $l1
            i64.load offset=40
            i64.xor
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=56
            local.get $l1
            i64.load offset=64
            i64.add
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=56
            i32.const 13
            call $2
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=64
            local.get $l1
            i64.load offset=56
            i64.xor
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=64
            i32.const 32
            call $2
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=40
            local.get $l1
            i64.load offset=48
            i64.add
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=40
            i32.const 16
            call $2
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=48
            local.get $l1
            i64.load offset=40
            i64.xor
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=40
            local.get $l1
            i64.load offset=64
            i64.add
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=40
            i32.const 21
            call $2
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=64
            local.get $l1
            i64.load offset=40
            i64.xor
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=56
            local.get $l1
            i64.load offset=48
            i64.add
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=56
            i32.const 17
            call $2
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=48
            local.get $l1
            i64.load offset=56
            i64.xor
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=48
            i32.const 32
            call $2
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=56
            local.get $l1
            i64.load offset=64
            i64.add
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=56
            i32.const 13
            call $2
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=64
            local.get $l1
            i64.load offset=56
            i64.xor
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=64
            i32.const 32
            call $2
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=40
            local.get $l1
            i64.load offset=48
            i64.add
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=40
            i32.const 16
            call $2
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=48
            local.get $l1
            i64.load offset=40
            i64.xor
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=40
            local.get $l1
            i64.load offset=64
            i64.add
            i64.store offset=64
            local.get $l1
            local.get $l1
            i64.load offset=40
            i32.const 21
            call $2
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=64
            local.get $l1
            i64.load offset=40
            i64.xor
            i64.store offset=40
            local.get $l1
            local.get $l1
            i64.load offset=56
            local.get $l1
            i64.load offset=48
            i64.add
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=56
            i32.const 17
            call $2
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=48
            local.get $l1
            i64.load offset=56
            i64.xor
            i64.store offset=56
            local.get $l1
            local.get $l1
            i64.load offset=48
            i32.const 32
            call $2
            i64.store offset=48
            local.get $l1
            local.get $l1
            i64.load offset=8
            local.get $l1
            i64.load offset=64
            i64.xor
            i64.store offset=64
            local.get $l1
            local.get $l1
            i32.load offset=88
            i32.const 8
            i32.add
            i32.store offset=88
            br $L2
          end
        end
        block $B4
          block $B5
            block $B6
              block $B7
                block $B8
                  block $B9
                    block $B10
                      block $B11
                        local.get $l1
                        i32.load
                        i32.const 1
                        i32.sub
                        br_table $B5 $B6 $B7 $B8 $B9 $B10 $B11 $B4
                      end
                      local.get $l1
                      local.get $l1
                      i64.load offset=32
                      local.get $l1
                      i32.load offset=88
                      i32.const 6
                      i32.add
                      i64.load8_u
                      i64.const 48
                      i64.shl
                      i64.or
                      i64.store offset=32
                    end
                    local.get $l1
                    local.get $l1
                    i64.load offset=32
                    local.get $l1
                    i32.load offset=88
                    i32.const 5
                    i32.add
                    i64.load8_u
                    i64.const 40
                    i64.shl
                    i64.or
                    i64.store offset=32
                  end
                  local.get $l1
                  local.get $l1
                  i64.load offset=32
                  local.get $l1
                  i32.load offset=88
                  i32.const 4
                  i32.add
                  i64.load8_u
                  i64.const 32
                  i64.shl
                  i64.or
                  i64.store offset=32
                end
                local.get $l1
                local.get $l1
                i64.load offset=32
                local.get $l1
                i32.load offset=88
                i32.const 3
                i32.add
                i64.load8_u
                i64.const 24
                i64.shl
                i64.or
                i64.store offset=32
              end
              local.get $l1
              local.get $l1
              i64.load offset=32
              local.get $l1
              i32.load offset=88
              i32.const 2
              i32.add
              i64.load8_u
              i64.const 16
              i64.shl
              i64.or
              i64.store offset=32
            end
            local.get $l1
            local.get $l1
            i64.load offset=32
            local.get $l1
            i32.load offset=88
            i32.const 1
            i32.add
            i64.load8_u
            i64.const 8
            i64.shl
            i64.or
            i64.store offset=32
          end
          local.get $l1
          local.get $l1
          i32.load offset=88
          i64.load8_u
          local.get $l1
          i64.load offset=32
          i64.or
          i64.store offset=32
        end
        local.get $l1
        local.get $l1
        i64.load offset=32
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=32
        local.get $l1
        i64.load offset=64
        i64.xor
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=48
        i64.const 255
        i64.xor
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 13
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=64
        i32.const 32
        call $2
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 16
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=64
        i64.add
        i64.store offset=64
        local.get $l1
        local.get $l1
        i64.load offset=40
        i32.const 21
        call $2
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=40
        i64.xor
        i64.store offset=40
        local.get $l1
        local.get $l1
        i64.load offset=56
        local.get $l1
        i64.load offset=48
        i64.add
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=56
        i32.const 17
        call $2
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.store offset=56
        local.get $l1
        local.get $l1
        i64.load offset=48
        i32.const 32
        call $2
        i64.store offset=48
        local.get $l1
        local.get $l1
        i64.load offset=40
        local.get $l1
        i64.load offset=48
        local.get $l1
        i64.load offset=64
        local.get $l1
        i64.load offset=56
        i64.xor
        i64.xor
        i64.xor
        i64.store offset=32
        local.get $l1
        i64.load offset=32
        local.set $l6
        global.get $g0
        i32.const 16
        i32.sub
        local.tee $l3
        local.get $l1
        i32.load offset=92
        i32.store offset=12
        local.get $l3
        local.get $l6
        i64.store
        local.get $l3
        i32.load offset=12
        local.get $l3
        i64.load align=1
        i64.store align=1
        local.get $l1
        i32.const 96
        i32.add
        global.set $g0
        block $B12
          local.get $p0
          local.get $l5
          i32.const 1
          i32.add
          local.tee $l5
          i32.ne
          br_if $L1
          br $B0
        end
        unreachable
      end
      unreachable
    end
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    local.get $l4)
  (func $5 (type $t1) (result i32)
    global.get $g0)
  (func $6 (type $t4) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $7 (type $t0) (param $p0 i32) (result i32)
    global.get $g0
    local.get $p0
    i32.sub
    i32.const -16
    i32.and
    local.tee $p0
    global.set $g0
    local.get $p0)
  (func $8 (type $t1) (result i32)
    i32.const 272)
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 8480))
  (export "memory" (memory 0))
  (export "entry" (func $4))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func $8))
  (export "stackSave" (func $5))
  (export "stackRestore" (func $6))
  (export "stackAlloc" (func $7))
  (data $d0 (i32.const 257) "\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f"))
