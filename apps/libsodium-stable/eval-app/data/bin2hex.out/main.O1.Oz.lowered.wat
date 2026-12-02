(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func (result i32)))
  (type $t2 (func))
  (type $t3 (func (param i32)))
  (func $entry (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    global.get $g0
    i32.const 80
    i32.sub
    local.tee $l5
    global.set $g0
    i32.const 1234567789
    local.set $l7
    block $B0
      local.get $p0
      i32.const 0
      i32.le_s
      br_if $B0
      loop $L1
        global.get $g0
        i32.const 32
        i32.sub
        local.tee $l2
        global.set $g0
        local.get $l2
        local.get $l5
        i32.const 32
        i32.add
        i32.store offset=28
        local.get $l2
        i32.const 33
        i32.store offset=24
        local.get $l2
        i32.const 256
        i32.store offset=20
        local.get $l2
        i32.const 16
        i32.store offset=16
        local.get $l2
        i32.const 0
        i32.store offset=12
        block $B2
          local.get $l2
          i32.load offset=16
          i32.const 2147483647
          i32.lt_u
          if $I3
            local.get $l2
            i32.load offset=24
            local.get $l2
            i32.load offset=16
            i32.const 1
            i32.shl
            i32.gt_u
            br_if $B2
          end
          global.get $g0
          i32.const 16
          i32.sub
          local.tee $p0
          global.set $g0
          local.get $p0
          i32.const 272
          i32.load
          i32.store offset=12
          local.get $p0
          i32.load offset=12
          if $I4
            local.get $p0
            i32.load offset=12
            call_indirect $__indirect_function_table (type $t2)
          end
          unreachable
        end
        loop $L5
          local.get $l2
          i32.load offset=12
          local.get $l2
          i32.load offset=16
          i32.lt_u
          if $I6
            local.get $l2
            local.get $l2
            i32.load offset=20
            local.get $l2
            i32.load offset=12
            i32.add
            i32.load8_u
            i32.const 15
            i32.and
            i32.store
            local.get $l2
            local.get $l2
            i32.load offset=20
            local.get $l2
            i32.load offset=12
            i32.add
            i32.load8_u
            i32.const 4
            i32.shr_u
            i32.store offset=4
            local.get $l2
            local.get $l2
            i32.load offset=4
            i32.const 87
            i32.add
            local.get $l2
            i32.load offset=4
            i32.const 10
            i32.sub
            i32.const 8
            i32.shr_u
            i32.const -39
            i32.and
            i32.add
            i32.const 255
            i32.and
            local.get $l2
            i32.load
            i32.const 87
            i32.add
            local.get $l2
            i32.load
            i32.const 10
            i32.sub
            i32.const 8
            i32.shr_u
            i32.const -39
            i32.and
            i32.add
            i32.const 255
            i32.and
            i32.const 8
            i32.shl
            i32.or
            i32.store offset=8
            local.get $l2
            i32.load offset=28
            local.get $l2
            i32.load offset=12
            i32.const 1
            i32.shl
            i32.add
            local.get $l2
            i32.load offset=8
            i32.store8
            local.get $l2
            local.get $l2
            i32.load offset=8
            i32.const 8
            i32.shr_u
            i32.store offset=8
            local.get $l2
            i32.load offset=28
            local.get $l2
            i32.load offset=12
            i32.const 1
            i32.shl
            i32.const 1
            i32.add
            i32.add
            local.get $l2
            i32.load offset=8
            i32.store8
            local.get $l2
            local.get $l2
            i32.load offset=12
            i32.const 1
            i32.add
            i32.store offset=12
            br $L5
          end
        end
        local.get $l2
        i32.load offset=28
        local.get $l2
        i32.load offset=12
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store8
        local.get $l2
        i32.load offset=28
        local.set $l3
        local.get $l2
        i32.const 32
        i32.add
        global.set $g0
        local.get $l3
        i32.eqz
        if $I7
          i32.const -1
          local.set $l7
          br $B0
        end
        global.get $g0
        i32.const 48
        i32.sub
        local.tee $l1
        global.set $g0
        local.get $l1
        local.get $l5
        i32.const 16
        i32.add
        i32.store offset=44
        local.get $l1
        i32.const 16
        i32.store offset=40
        local.get $l1
        local.get $l5
        i32.const 32
        i32.add
        i32.store offset=36
        local.get $l1
        i32.const 33
        i32.store offset=32
        local.get $l1
        i32.const 0
        i32.store offset=28
        local.get $l1
        local.get $l5
        i32.const 12
        i32.add
        i32.store offset=24
        local.get $l1
        local.get $l5
        i32.const 8
        i32.add
        i32.store offset=20
        local.get $l1
        i32.const 0
        i32.store offset=16
        local.get $l1
        i32.const 0
        i32.store offset=12
        local.get $l1
        i32.const 0
        i32.store offset=8
        local.get $l1
        i32.const 0
        i32.store8 offset=6
        local.get $l1
        i32.const 0
        i32.store8
        loop $L8
          block $B9
            local.get $l1
            i32.load offset=12
            local.get $l1
            i32.load offset=32
            i32.ge_u
            br_if $B9
            local.get $l1
            local.get $l1
            i32.load offset=36
            local.get $l1
            i32.load offset=12
            i32.add
            i32.load8_u
            i32.store8 offset=7
            local.get $l1
            local.get $l1
            i32.load8_u offset=7
            i32.const 48
            i32.xor
            i32.store8 offset=2
            local.get $l1
            local.get $l1
            i32.load8_u offset=2
            i32.const 10
            i32.sub
            i32.const 8
            i32.shr_u
            i32.store8 offset=3
            local.get $l1
            local.get $l1
            i32.load8_u offset=7
            i32.const -33
            i32.and
            i32.const 55
            i32.sub
            i32.store8 offset=4
            local.get $l1
            local.get $l1
            i32.load8_u offset=4
            local.tee $l2
            i32.const 10
            i32.sub
            local.get $l2
            i32.const 16
            i32.sub
            i32.xor
            i32.const 8
            i32.shr_u
            i32.store8 offset=5
            local.get $l1
            i32.load8_u offset=3
            local.get $l1
            i32.load8_u offset=5
            i32.or
            i32.eqz
            if $I10
              local.get $l1
              i32.load offset=28
              i32.eqz
              br_if $B9
              local.get $l1
              i32.load8_u
              br_if $B9
              block $B11 (result i32)
                local.get $l1
                i32.load offset=28
                local.set $l2
                block $B12
                  local.get $l1
                  i32.load8_u offset=7
                  local.tee $l8
                  local.tee $l6
                  local.tee $l3
                  if $I13
                    local.get $l2
                    i32.const 3
                    i32.and
                    if $I14
                      loop $L15
                        local.get $l2
                        i32.load8_u
                        local.tee $l4
                        i32.eqz
                        local.get $l4
                        local.get $l6
                        i32.eq
                        i32.or
                        br_if $B12
                        local.get $l2
                        i32.const 1
                        i32.add
                        local.tee $l2
                        i32.const 3
                        i32.and
                        br_if $L15
                      end
                    end
                    block $B16
                      local.get $l2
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
                      br_if $B16
                      local.get $l3
                      i32.const 16843009
                      i32.mul
                      local.set $l3
                      loop $L17
                        local.get $l3
                        local.get $l4
                        i32.xor
                        local.tee $l4
                        i32.const -1
                        i32.xor
                        local.get $l4
                        i32.const 16843009
                        i32.sub
                        i32.and
                        i32.const -2139062144
                        i32.and
                        br_if $B16
                        local.get $l2
                        i32.load offset=4
                        local.set $l4
                        local.get $l2
                        i32.const 4
                        i32.add
                        local.set $l2
                        local.get $l4
                        i32.const 16843009
                        i32.sub
                        local.get $l4
                        i32.const -1
                        i32.xor
                        i32.and
                        i32.const -2139062144
                        i32.and
                        i32.eqz
                        br_if $L17
                      end
                    end
                    loop $L18
                      local.get $l2
                      local.tee $l3
                      i32.load8_u
                      local.tee $l4
                      if $I19
                        local.get $l2
                        i32.const 1
                        i32.add
                        local.set $l2
                        local.get $l4
                        local.get $l6
                        i32.ne
                        br_if $L18
                      end
                    end
                    local.get $l3
                    br $B11
                  end
                  block $B20 (result i32)
                    local.get $l2
                    local.set $l3
                    block $B21
                      local.get $l2
                      i32.const 3
                      i32.and
                      if $I22
                        loop $L23
                          local.get $l3
                          i32.load8_u
                          i32.eqz
                          br_if $B21
                          local.get $l3
                          i32.const 1
                          i32.add
                          local.tee $l3
                          i32.const 3
                          i32.and
                          br_if $L23
                        end
                      end
                      loop $L24
                        local.get $l3
                        local.tee $l4
                        i32.const 4
                        i32.add
                        local.set $l3
                        local.get $l4
                        i32.load
                        local.tee $l6
                        i32.const -1
                        i32.xor
                        local.get $l6
                        i32.const 16843009
                        i32.sub
                        i32.and
                        i32.const -2139062144
                        i32.and
                        i32.eqz
                        br_if $L24
                      end
                      local.get $l4
                      local.get $l2
                      i32.sub
                      local.tee $l3
                      local.get $l6
                      i32.const 255
                      i32.and
                      i32.eqz
                      br_if $B20
                      drop
                      loop $L25
                        local.get $l4
                        i32.load8_u offset=1
                        local.set $l6
                        local.get $l4
                        i32.const 1
                        i32.add
                        local.tee $l3
                        local.set $l4
                        local.get $l6
                        br_if $L25
                      end
                    end
                    local.get $l3
                    local.get $l2
                    i32.sub
                  end
                  local.get $l2
                  i32.add
                  br $B11
                end
                local.get $l2
              end
              local.tee $l2
              i32.const 0
              local.get $l2
              i32.load8_u
              local.get $l8
              i32.eq
              select
              i32.eqz
              br_if $B9
              local.get $l1
              local.get $l1
              i32.load offset=12
              i32.const 1
              i32.add
              i32.store offset=12
              br $L8
            end
            local.get $l1
            local.get $l1
            i32.load8_u offset=3
            local.get $l1
            i32.load8_u offset=2
            i32.and
            local.get $l1
            i32.load8_u offset=5
            local.get $l1
            i32.load8_u offset=4
            i32.and
            i32.or
            i32.store8 offset=1
            local.get $l1
            i32.load offset=16
            local.get $l1
            i32.load offset=40
            i32.ge_u
            if $I26
              local.get $l1
              i32.const -1
              i32.store offset=8
              i32.const 276
              i32.const 34
              i32.store
            else
              block $B27
                local.get $l1
                i32.load8_u
                i32.eqz
                if $I28
                  local.get $l1
                  local.get $l1
                  i32.load8_u offset=1
                  i32.const 4
                  i32.shl
                  i32.store8 offset=6
                  br $B27
                end
                local.get $l1
                i32.load8_u offset=6
                local.get $l1
                i32.load8_u offset=1
                i32.or
                local.set $l2
                local.get $l1
                i32.load offset=44
                local.set $l3
                local.get $l1
                local.get $l1
                i32.load offset=16
                local.tee $l4
                i32.const 1
                i32.add
                i32.store offset=16
                local.get $l3
                local.get $l4
                i32.add
                local.get $l2
                i32.store8
              end
              local.get $l1
              local.get $l1
              i32.load8_u
              i32.const -1
              i32.xor
              i32.store8
              local.get $l1
              local.get $l1
              i32.load offset=12
              i32.const 1
              i32.add
              i32.store offset=12
              br $L8
            end
          end
        end
        local.get $l1
        i32.load8_u
        if $I29
          local.get $l1
          local.get $l1
          i32.load offset=12
          i32.const 1
          i32.sub
          i32.store offset=12
          i32.const 276
          i32.const 22
          i32.store
          local.get $l1
          i32.const -1
          i32.store offset=8
        end
        local.get $l1
        i32.load offset=8
        if $I30
          local.get $l1
          i32.const 0
          i32.store offset=16
        end
        block $B31
          local.get $l1
          i32.load offset=20
          if $I32
            local.get $l1
            i32.load offset=20
            local.get $l1
            i32.load offset=36
            local.get $l1
            i32.load offset=12
            i32.add
            i32.store
            br $B31
          end
          local.get $l1
          i32.load offset=12
          local.get $l1
          i32.load offset=32
          i32.ne
          if $I33
            i32.const 276
            i32.const 22
            i32.store
            local.get $l1
            i32.const -1
            i32.store offset=8
          end
        end
        local.get $l1
        i32.load offset=24
        if $I34
          local.get $l1
          i32.load offset=24
          local.get $l1
          i32.load offset=16
          i32.store
        end
        local.get $l1
        i32.load offset=8
        local.set $l2
        local.get $l1
        i32.const 48
        i32.add
        global.set $g0
        local.get $l2
        if $I35
          i32.const -3
          local.set $l7
          br $B0
        end
        local.get $l5
        i32.load offset=12
        i32.const 16
        i32.eq
        if $I36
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
      local.set $l7
    end
    local.get $l5
    i32.const 80
    i32.add
    global.set $g0
    local.get $l7
    return)
  (func $__errno_location (type $t1) (result i32)
    i32.const 276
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
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 1 1)
  (global $g0 (mut i32) (i32.const 8480))
  (global $g1 (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func $entry))
  (export "__errno_location" (func $__errno_location))
  (export "__indirect_function_table" (table 0))
  (export "stackSave" (func $stackSave))
  (export "stackRestore" (func $stackRestore))
  (export "stackAlloc" (func $stackAlloc))
  (data $d0 (i32.const 256) "\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f\10"))
