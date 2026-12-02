(module
  (type $t0 (func (param i32) (result i32)))
  (type $t1 (func (result i32)))
  (type $t2 (func (param i32)))
  (func $eval_base64_fixed (type $t1) (result i32)
    (local $l0 i32) (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32)
    global.get $g0
    i32.const -64
    i32.add
    local.tee $l2
    global.set $g0
    local.get $l2
    i32.const 1032
    i64.load
    i64.store offset=40
    local.get $l2
    i32.const 1024
    i64.load
    i64.store offset=32
    block $B0 (result i32)
      local.get $l2
      i32.const 32
      i32.add
      local.set $l1
      local.get $l2
      i32.eqz
      if $I1
        local.get $l2
        i32.const 21
        i32.store offset=60
        i32.const -42
        br $B0
      end
      local.get $l2
      local.set $l0
      loop $L2
        local.get $l1
        i32.load8_u offset=2
        local.set $l3
        local.get $l1
        i32.load8_u offset=1
        local.set $l5
        local.get $l0
        local.get $l1
        i32.load8_u
        local.tee $l6
        i32.const 2
        i32.shr_u
        call $f1
        i32.store8
        local.get $l0
        local.get $l6
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        local.get $l5
        i32.const 4
        i32.shr_u
        i32.or
        call $f1
        i32.store8 offset=1
        local.get $l0
        local.get $l5
        i32.const 2
        i32.shl
        i32.const 60
        i32.and
        local.get $l3
        i32.const 6
        i32.shr_u
        i32.or
        call $f1
        i32.store8 offset=2
        local.get $l0
        local.get $l3
        i32.const 63
        i32.and
        call $f1
        i32.store8 offset=3
        local.get $l0
        i32.const 4
        i32.add
        local.set $l0
        local.get $l1
        i32.const 3
        i32.add
        local.set $l1
        local.get $l4
        i32.const 3
        i32.add
        local.tee $l4
        i32.const 15
        i32.lt_u
        br_if $L2
      end
      local.get $l4
      i32.const 15
      i32.lt_u
      if $I3
        local.get $l1
        i32.load8_u
        local.set $l5
        i32.const 0
        local.set $l3
        local.get $l4
        i32.const 1
        i32.add
        i32.const 15
        i32.ge_u
        local.tee $l4
        i32.eqz
        if $I4
          local.get $l1
          i32.load8_u offset=1
          local.set $l3
        end
        local.get $l0
        local.get $l5
        i32.const 252
        i32.and
        i32.const 2
        i32.shr_u
        call $f1
        i32.store8
        local.get $l0
        local.get $l5
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        local.get $l3
        i32.const 4
        i32.shr_u
        i32.or
        call $f1
        i32.store8 offset=1
        i32.const 61
        local.set $l1
        local.get $l4
        i32.eqz
        if $I5
          local.get $l3
          i32.const 2
          i32.shl
          i32.const 60
          i32.and
          call $f1
          local.set $l1
        end
        local.get $l0
        i32.const 61
        i32.store8 offset=3
        local.get $l0
        local.get $l1
        i32.store8 offset=2
        local.get $l0
        i32.const 4
        i32.add
        local.set $l0
      end
      local.get $l2
      local.get $l0
      local.get $l2
      i32.sub
      i32.store offset=60
      local.get $l0
      i32.const 0
      i32.store8
      i32.const 0
    end
    local.set $l0
    local.get $l2
    i32.load
    local.set $l1
    local.get $l2
    i32.const -64
    i32.sub
    global.set $g0
    i32.const 34952
    local.get $l1
    local.get $l0
    select)
  (func $f1 (type $t0) (param $p0 i32) (result i32)
    local.get $p0
    i32.const 16321
    i32.add
    i32.const 63
    local.get $p0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.const 47
    i32.and
    local.get $p0
    i32.const 16322
    i32.add
    i32.const 62
    local.get $p0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.const 43
    i32.and
    local.get $p0
    i32.const 4
    i32.sub
    local.get $p0
    i32.const 65484
    i32.add
    i32.const 61
    local.get $p0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.and
    local.get $p0
    i32.const 71
    i32.add
    local.get $p0
    i32.const 65510
    i32.add
    i32.const 51
    local.get $p0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get $p0
    i32.const 65
    i32.add
    i32.const 25
    local.get $p0
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    i32.or
    i32.or
    i32.or
    i32.or
    i32.const 255
    i32.and)
  (func $malloc (type $t0) (param $p0 i32) (result i32)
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
                          i32.const 1048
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
                              i32.const 1088
                              i32.add
                              local.tee $p0
                              local.get $l1
                              i32.const 1096
                              i32.add
                              i32.load
                              local.tee $l1
                              i32.load offset=8
                              local.tee $l5
                              i32.eq
                              if $I13
                                i32.const 1048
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
                          i32.const 1056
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
                              i32.const 1088
                              i32.add
                              local.tee $l2
                              local.get $p0
                              i32.const 1096
                              i32.add
                              i32.load
                              local.tee $p0
                              i32.load offset=8
                              local.tee $l5
                              i32.eq
                              if $I16
                                i32.const 1048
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
                              i32.const 1088
                              i32.add
                              local.set $l1
                              i32.const 1068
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
                                  i32.const 1048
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
                            i32.const 1068
                            local.get $l7
                            i32.store
                            i32.const 1056
                            local.get $l5
                            i32.store
                            br $B0
                          end
                          i32.const 1052
                          i32.load
                          local.tee $l11
                          i32.eqz
                          br_if $B9
                          local.get $l11
                          i32.ctz
                          i32.const 2
                          i32.shl
                          i32.const 1352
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
                        i32.const 1052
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
                              i32.const 1352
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
                              i32.const 1352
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
                        i32.const 1056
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
                      i32.const 1056
                      i32.load
                      local.tee $l5
                      i32.le_u
                      if $I39
                        i32.const 1068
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
                        i32.const 1056
                        local.get $l1
                        i32.store
                        i32.const 1068
                        local.get $l2
                        i32.store
                        local.get $p0
                        i32.const 8
                        i32.add
                        local.set $p0
                        br $B0
                      end
                      local.get $l6
                      i32.const 1060
                      i32.load
                      local.tee $l2
                      i32.lt_u
                      if $I42
                        i32.const 1060
                        local.get $l2
                        local.get $l6
                        i32.sub
                        local.tee $l1
                        i32.store
                        i32.const 1072
                        i32.const 1072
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
                        i32.const 1520
                        i32.load
                        if $I44
                          i32.const 1528
                          i32.load
                          br $B43
                        end
                        i32.const 1532
                        i64.const -1
                        i64.store align=4
                        i32.const 1524
                        i64.const 17592186048512
                        i64.store align=4
                        i32.const 1520
                        local.get $l10
                        i32.const 12
                        i32.add
                        i32.const -16
                        i32.and
                        i32.const 1431655768
                        i32.xor
                        i32.store
                        i32.const 1540
                        i32.const 0
                        i32.store
                        i32.const 1492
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
                      i32.const 1488
                      i32.load
                      local.tee $l5
                      if $I45
                        i32.const 1480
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
                        i32.const 1492
                        i32.load8_u
                        i32.const 4
                        i32.and
                        i32.eqz
                        if $I47
                          block $B48
                            block $B49
                              block $B50
                                block $B51
                                  i32.const 1072
                                  i32.load
                                  local.tee $l5
                                  if $I52
                                    i32.const 1496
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
                                  call $f3
                                  local.tee $l2
                                  i32.const -1
                                  i32.eq
                                  br_if $B48
                                  local.get $l1
                                  local.set $l4
                                  i32.const 1524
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
                                  i32.const 1488
                                  i32.load
                                  local.tee $p0
                                  if $I56
                                    i32.const 1480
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
                                  call $f3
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
                                call $f3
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
                              i32.const 1528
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
                              call $f3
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
                          i32.const 1492
                          i32.const 1492
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                        end
                        local.get $l1
                        call $f3
                        local.set $l2
                        i32.const 0
                        call $f3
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
                      i32.const 1480
                      i32.const 1480
                      i32.load
                      local.get $l4
                      i32.add
                      local.tee $p0
                      i32.store
                      i32.const 1484
                      i32.load
                      local.get $p0
                      i32.lt_u
                      if $I58
                        i32.const 1484
                        local.get $p0
                        i32.store
                      end
                      block $B59
                        i32.const 1072
                        i32.load
                        local.tee $l3
                        if $I60
                          i32.const 1496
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
                        i32.const 1064
                        i32.load
                        local.tee $p0
                        i32.const 0
                        local.get $p0
                        local.get $l2
                        i32.le_u
                        select
                        i32.eqz
                        if $I62
                          i32.const 1064
                          local.get $l2
                          i32.store
                        end
                        i32.const 0
                        local.set $p0
                        i32.const 1500
                        local.get $l4
                        i32.store
                        i32.const 1496
                        local.get $l2
                        i32.store
                        i32.const 1080
                        i32.const -1
                        i32.store
                        i32.const 1084
                        i32.const 1520
                        i32.load
                        i32.store
                        i32.const 1508
                        i32.const 0
                        i32.store
                        loop $L63
                          local.get $p0
                          i32.const 3
                          i32.shl
                          local.tee $l1
                          i32.const 1096
                          i32.add
                          local.get $l1
                          i32.const 1088
                          i32.add
                          local.tee $l5
                          i32.store
                          local.get $l1
                          i32.const 1100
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
                        i32.const 1060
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
                        i32.const 1072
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
                        i32.const 1076
                        i32.const 1536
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
                      i32.const 1072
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
                      i32.const 1060
                      i32.const 1060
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
                      i32.const 1076
                      i32.const 1536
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
                i32.const 1064
                i32.load
                local.get $l2
                i32.gt_u
                if $I64
                  i32.const 1064
                  local.get $l2
                  i32.store
                end
                local.get $l2
                local.get $l4
                i32.add
                local.set $l5
                i32.const 1496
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
                i32.const 1496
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
                i32.const 1060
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
                i32.const 1072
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
                i32.const 1076
                i32.const 1536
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
                i32.const 1504
                i64.load align=4
                i64.store offset=16 align=4
                local.get $l1
                i32.const 1496
                i64.load align=4
                i64.store offset=8 align=4
                i32.const 1504
                local.get $l1
                i32.const 8
                i32.add
                i32.store
                i32.const 1500
                local.get $l4
                i32.store
                i32.const 1496
                local.get $l2
                i32.store
                i32.const 1508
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
                    i32.const 1088
                    i32.add
                    local.set $p0
                    block $B74 (result i32)
                      i32.const 1048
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
                        i32.const 1048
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
                  i32.const 1352
                  i32.add
                  local.set $l1
                  block $B77
                    block $B78
                      i32.const 1052
                      i32.load
                      local.tee $l5
                      i32.const 1
                      local.get $p0
                      i32.shl
                      local.tee $l4
                      i32.and
                      i32.eqz
                      if $I79
                        i32.const 1052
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
              i32.const 1060
              i32.load
              local.tee $p0
              local.get $l6
              i32.le_u
              br_if $B4
              i32.const 1060
              local.get $p0
              local.get $l6
              i32.sub
              local.tee $l1
              i32.store
              i32.const 1072
              i32.const 1072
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
            i32.const 1044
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
            i32.const 1072
            i32.load
            local.get $l4
            i32.eq
            if $I82
              i32.const 1072
              local.get $l3
              i32.store
              i32.const 1060
              i32.const 1060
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
            i32.const 1068
            i32.load
            local.get $l4
            i32.eq
            if $I83
              i32.const 1068
              local.get $l3
              i32.store
              i32.const 1056
              i32.const 1056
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
                    i32.const 1048
                    i32.const 1048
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
                  i32.const 1352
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
                    i32.const 1052
                    i32.const 1052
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
              i32.const 1088
              i32.add
              local.set $p0
              block $B99 (result i32)
                i32.const 1048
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
                  i32.const 1048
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
            i32.const 1352
            i32.add
            local.set $p0
            block $B102
              block $B103
                i32.const 1052
                i32.load
                local.tee $l1
                i32.const 1
                local.get $l2
                i32.shl
                local.tee $l5
                i32.and
                i32.eqz
                if $I104
                  i32.const 1052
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
            i32.const 1352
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
              i32.const 1052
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
            i32.const 1088
            i32.add
            local.set $p0
            block $B115 (result i32)
              i32.const 1048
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
                i32.const 1048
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
          i32.const 1352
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
                i32.const 1052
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
          i32.const 1352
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
            i32.const 1052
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
          i32.const 1088
          i32.add
          local.set $p0
          i32.const 1068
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
              i32.const 1048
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
        i32.const 1068
        local.get $l5
        i32.store
        i32.const 1056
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
  (func $f3 (type $t0) (param $p0 i32) (result i32)
    (local $l1 i32) (local $l2 i32)
    i32.const 1040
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
      i32.const 1044
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 1040
    local.get $p0
    i32.store
    local.get $l1)
  (func $_emscripten_stack_restore (type $t2) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t1) (result i32)
    global.get $g0)
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 67088))
  (global $__heap_base i32 (i32.const 67088))
  (export "memory" (memory 0))
  (export "eval_base64_fixed" (func $eval_base64_fixed))
  (export "__indirect_function_table" (table 0))
  (export "malloc" (func $malloc))
  (export "__heap_base" (global 1))
  (export "_emscripten_stack_restore" (func $_emscripten_stack_restore))
  (export "emscripten_stack_get_current" (func $emscripten_stack_get_current))
  (data $d0 (i32.const 1024) "Hello, World!!!")
  (data $d1 (i32.const 1040) "\10\06\01"))
