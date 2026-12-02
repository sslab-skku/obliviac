(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (result i32)))
  (type (;2;) (func (param i32)))
  (type (;3;) (func (param i32 i32) (result i32)))
  (func (;0;) (type 1) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    i32.const 1032
    i32.load
    local.set 2
    local.get 1
    i32.const 1036
    i32.load
    local.set 0
    local.get 2
    i32.store offset=40
    local.get 1
    local.get 0
    i32.store offset=44
    i32.const 1024
    i32.load
    local.set 2
    local.get 1
    i32.const 1028
    i32.load
    local.set 0
    local.get 2
    i32.store offset=32
    local.get 1
    local.get 0
    i32.store offset=36
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 32
      i32.add
      local.set 2
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 21
        i32.store offset=60
        i32.const -42
        br 1 (;@1;)
      end
      local.get 1
      local.set 0
      loop  ;; label = @2
        local.get 2
        i32.load8_u offset=2
        local.set 3
        local.get 2
        i32.load8_u offset=1
        local.set 5
        local.get 0
        local.get 2
        i32.load8_u
        local.tee 6
        i32.const 2
        i32.shr_u
        call 1
        i32.store8
        local.get 0
        local.get 6
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        local.get 5
        i32.const 4
        i32.shr_u
        i32.or
        call 1
        i32.store8 offset=1
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.const 60
        i32.and
        local.get 3
        i32.const 6
        i32.shr_u
        i32.or
        call 1
        i32.store8 offset=2
        local.get 0
        local.get 3
        i32.const 63
        i32.and
        call 1
        i32.store8 offset=3
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 2
        i32.const 3
        i32.add
        local.set 2
        local.get 4
        i32.const 3
        i32.add
        local.tee 4
        i32.const 15
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 1
      local.get 4
      i32.const 15
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 2
        i32.load8_u
        local.set 5
        i32.const 0
        local.set 3
        local.get 4
        i32.const 1
        i32.add
        i32.const 15
        i32.ge_u
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 2
          i32.load8_u offset=1
        end
        local.set 3
        local.get 0
        local.get 5
        i32.const 252
        i32.and
        i32.const 2
        i32.shr_u
        call 1
        i32.store8
        local.get 0
        local.get 5
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        local.get 3
        i32.const 4
        i32.shr_u
        i32.or
        call 1
        i32.store8 offset=1
        i32.const 61
        local.set 2
        local.get 4
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 3
          i32.const 2
          i32.shl
          i32.const 60
          i32.and
          call 1
        end
        local.set 2
        local.get 0
        i32.const 61
        i32.store8 offset=3
        local.get 0
        local.get 2
        i32.store8 offset=2
        local.get 0
        i32.const 4
        i32.add
      else
        local.get 0
      end
      local.tee 0
      local.get 1
      i32.sub
      i32.store offset=60
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
    end
    local.set 0
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const -64
    i32.sub
    global.set 0
    i32.const 34952
    local.get 2
    local.get 0
    select
    return)
  (func (;1;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 16321
    i32.add
    i32.const 63
    local.get 0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.const 47
    i32.and
    local.get 0
    i32.const 16322
    i32.add
    i32.const 62
    local.get 0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.const 43
    i32.and
    local.get 0
    i32.const 4
    i32.sub
    local.get 0
    i32.const 65484
    i32.add
    i32.const 61
    local.get 0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.and
    local.get 0
    i32.const 71
    i32.add
    local.get 0
    i32.const 65510
    i32.add
    i32.const 51
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const 65
    i32.add
    i32.const 25
    local.get 0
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
    i32.and
    return)
  (func (;2;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.const 244
                        i32.le_u
                        if  ;; label = @11
                          i32.const 1048
                          i32.load
                          local.tee 3
                          i32.const 16
                          local.get 0
                          i32.const 11
                          i32.add
                          i32.const 504
                          i32.and
                          local.get 0
                          i32.const 11
                          i32.lt_u
                          select
                          local.tee 8
                          i32.const 3
                          i32.shr_u
                          local.tee 0
                          i32.shr_u
                          local.tee 1
                          i32.const 3
                          i32.and
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.const -1
                              i32.xor
                              i32.const 1
                              i32.and
                              local.get 0
                              i32.add
                              local.tee 2
                              i32.const 3
                              i32.shl
                              local.tee 1
                              i32.const 1088
                              i32.add
                              local.tee 0
                              local.get 1
                              i32.const 1096
                              i32.add
                              i32.load
                              local.tee 1
                              i32.load offset=8
                              local.tee 5
                              i32.eq
                              if  ;; label = @14
                                i32.const 1048
                                i32.const -2
                                local.get 2
                                call 7
                                local.get 3
                                i32.and
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.get 0
                              i32.store offset=12
                              local.get 0
                              local.get 5
                              i32.store offset=8
                            end
                            local.get 1
                            i32.const 8
                            i32.add
                            local.set 0
                            local.get 1
                            local.get 2
                            i32.const 3
                            i32.shl
                            local.tee 2
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get 1
                            local.get 2
                            i32.add
                            local.tee 1
                            local.get 1
                            i32.load offset=4
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            br 11 (;@1;)
                          end
                          local.get 8
                          i32.const 1056
                          i32.load
                          local.tee 6
                          i32.le_u
                          br_if 1 (;@10;)
                          local.get 1
                          if  ;; label = @12
                            block  ;; label = @13
                              i32.const 2
                              local.get 0
                              i32.shl
                              local.tee 2
                              i32.const 0
                              local.get 2
                              i32.sub
                              i32.or
                              local.get 1
                              local.get 0
                              i32.shl
                              i32.and
                              call 6
                              local.tee 1
                              i32.const 3
                              i32.shl
                              local.tee 0
                              i32.const 1088
                              i32.add
                              local.tee 2
                              local.get 0
                              i32.const 1096
                              i32.add
                              i32.load
                              local.tee 0
                              i32.load offset=8
                              local.tee 5
                              i32.eq
                              if  ;; label = @14
                                i32.const 1048
                                i32.const -2
                                local.get 1
                                call 7
                                local.get 3
                                i32.and
                                local.tee 3
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.get 2
                              i32.store offset=12
                              local.get 2
                              local.get 5
                              i32.store offset=8
                            end
                            local.get 0
                            local.get 8
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get 0
                            local.get 8
                            i32.add
                            local.tee 7
                            local.get 1
                            i32.const 3
                            i32.shl
                            local.tee 1
                            local.get 8
                            i32.sub
                            local.tee 5
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get 0
                            local.get 1
                            i32.add
                            local.get 5
                            i32.store
                            local.get 6
                            if  ;; label = @13
                              local.get 6
                              i32.const -8
                              i32.and
                              i32.const 1088
                              i32.add
                              local.set 1
                              i32.const 1068
                              i32.load
                              local.set 2
                              block (result i32)  ;; label = @14
                                local.get 3
                                i32.const 1
                                local.get 6
                                i32.const 3
                                i32.shr_u
                                i32.shl
                                local.tee 4
                                i32.and
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1048
                                  local.get 3
                                  local.get 4
                                  i32.or
                                  i32.store
                                  local.get 1
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.load offset=8
                              end
                              local.set 4
                              local.get 1
                              local.get 2
                              i32.store offset=8
                              local.get 4
                              local.get 2
                              i32.store offset=12
                              local.get 2
                              local.get 1
                              i32.store offset=12
                              local.get 2
                              local.get 4
                              i32.store offset=8
                            end
                            local.get 0
                            i32.const 8
                            i32.add
                            local.set 0
                            i32.const 1068
                            local.get 7
                            i32.store
                            i32.const 1056
                            local.get 5
                            i32.store
                            br 11 (;@1;)
                          end
                          i32.const 1052
                          i32.load
                          local.tee 11
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 11
                          call 6
                          i32.const 2
                          i32.shl
                          i32.const 1352
                          i32.add
                          i32.load
                          local.tee 2
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get 8
                          i32.sub
                          local.set 4
                          local.get 2
                          local.set 1
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=16
                              local.tee 0
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i32.load offset=20
                                local.tee 0
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                              local.get 0
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get 8
                              i32.sub
                              local.tee 1
                              local.get 4
                              local.get 1
                              local.get 4
                              i32.lt_u
                              local.tee 1
                              select
                              local.set 4
                              local.get 0
                              local.get 2
                              local.get 1
                              select
                              local.set 2
                              local.get 0
                              local.set 1
                              br 1 (;@12;)
                            end
                          end
                          local.get 2
                          i32.load offset=24
                          local.set 9
                          local.get 2
                          local.get 2
                          i32.load offset=12
                          local.tee 0
                          i32.ne
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=8
                            local.tee 1
                            local.get 0
                            i32.store offset=12
                            local.get 0
                            local.get 1
                            i32.store offset=8
                            br 10 (;@2;)
                          end
                          local.get 2
                          i32.load offset=20
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.const 20
                            i32.add
                          else
                            local.get 2
                            i32.load offset=16
                            local.tee 1
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 2
                            i32.const 16
                            i32.add
                          end
                          local.set 5
                          loop  ;; label = @12
                            local.get 5
                            local.set 7
                            local.get 1
                            local.tee 0
                            i32.const 20
                            i32.add
                            local.set 5
                            local.get 0
                            i32.load offset=20
                            local.tee 1
                            br_if 0 (;@12;)
                            local.get 0
                            i32.const 16
                            i32.add
                            local.set 5
                            local.get 0
                            i32.load offset=16
                            local.tee 1
                            br_if 0 (;@12;)
                          end
                          local.get 7
                          i32.const 0
                          i32.store
                          br 9 (;@2;)
                        end
                        i32.const -1
                        local.set 8
                        local.get 0
                        i32.const -65
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const 11
                        i32.add
                        local.tee 1
                        i32.const -8
                        i32.and
                        local.set 8
                        i32.const 1052
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 31
                        local.set 6
                        i32.const 0
                        local.get 8
                        i32.sub
                        local.set 4
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.const 16777204
                              i32.le_u
                              if (result i32)  ;; label = @14
                                local.get 8
                                i32.const 38
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.clz
                                local.tee 0
                                i32.sub
                                i32.shr_u
                                i32.const 1
                                i32.and
                                local.get 0
                                i32.const 1
                                i32.shl
                                i32.sub
                                i32.const 62
                                i32.add
                              else
                                local.get 6
                              end
                              local.tee 6
                              i32.const 2
                              i32.shl
                              i32.const 1352
                              i32.add
                              i32.load
                              local.tee 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set 0
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 0
                              local.get 8
                              i32.const 25
                              local.get 6
                              i32.const 1
                              i32.shr_u
                              i32.sub
                              i32.const 0
                              local.get 6
                              i32.const 31
                              i32.ne
                              select
                              i32.shl
                              local.set 2
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.load offset=4
                                  i32.const -8
                                  i32.and
                                  local.get 8
                                  i32.sub
                                  local.tee 3
                                  local.get 4
                                  i32.ge_u
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.set 5
                                  local.get 3
                                  local.tee 4
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 4
                                  local.get 1
                                  local.set 0
                                  br 3 (;@12;)
                                end
                                local.get 0
                                local.get 1
                                i32.load offset=20
                                local.tee 3
                                local.get 3
                                local.get 1
                                local.get 2
                                i32.const 29
                                i32.shr_u
                                i32.const 4
                                i32.and
                                i32.add
                                i32.load offset=16
                                local.tee 1
                                i32.eq
                                select
                                local.get 0
                                local.get 3
                                select
                                local.set 0
                                local.get 2
                                i32.const 1
                                i32.shl
                                local.set 2
                                local.get 1
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            local.get 5
                            i32.or
                            if (result i32)  ;; label = @13
                              local.get 0
                            else
                              i32.const 0
                              local.set 5
                              i32.const 2
                              local.get 6
                              i32.shl
                              local.tee 0
                              i32.const 0
                              local.get 0
                              i32.sub
                              i32.or
                              local.get 7
                              i32.and
                              local.tee 0
                              i32.eqz
                              br_if 3 (;@10;)
                              local.get 0
                              call 6
                              i32.const 2
                              i32.shl
                              i32.const 1352
                              i32.add
                              i32.load
                            end
                            local.tee 0
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get 8
                            i32.sub
                            local.tee 2
                            local.get 4
                            i32.lt_u
                            local.set 1
                            local.get 2
                            local.get 4
                            local.get 1
                            select
                            local.set 4
                            local.get 0
                            local.get 5
                            local.get 1
                            select
                            local.set 5
                            local.get 0
                            i32.load offset=16
                            local.tee 1
                            if (result i32)  ;; label = @13
                              local.get 1
                            else
                              local.get 0
                              i32.load offset=20
                            end
                            local.tee 0
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 1056
                        i32.load
                        local.get 8
                        i32.sub
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 5
                        i32.load offset=24
                        local.set 6
                        local.get 5
                        local.get 5
                        i32.load offset=12
                        local.tee 0
                        i32.ne
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=8
                          local.tee 1
                          local.get 0
                          i32.store offset=12
                          local.get 0
                          local.get 1
                          i32.store offset=8
                          br 8 (;@3;)
                        end
                        local.get 5
                        i32.load offset=20
                        local.tee 1
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 20
                          i32.add
                        else
                          local.get 5
                          i32.load offset=16
                          local.tee 1
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 5
                          i32.const 16
                          i32.add
                        end
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          local.set 3
                          local.get 1
                          local.tee 0
                          i32.const 20
                          i32.add
                          local.set 2
                          local.get 0
                          i32.load offset=20
                          local.tee 1
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const 16
                          i32.add
                          local.set 2
                          local.get 0
                          i32.load offset=16
                          local.tee 1
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        i32.const 0
                        i32.store
                        br 7 (;@3;)
                      end
                      local.get 8
                      i32.const 1056
                      i32.load
                      local.tee 5
                      i32.le_u
                      if  ;; label = @10
                        i32.const 1068
                        i32.load
                        local.set 0
                        block  ;; label = @11
                          local.get 5
                          local.get 8
                          i32.sub
                          local.tee 1
                          i32.const 16
                          i32.ge_u
                          if  ;; label = @12
                            local.get 0
                            local.get 8
                            i32.add
                            local.tee 2
                            local.get 1
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get 0
                            local.get 5
                            i32.add
                            local.get 1
                            i32.store
                            local.get 0
                            local.get 8
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 5
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get 0
                          local.get 5
                          i32.add
                          local.tee 1
                          local.get 1
                          i32.load offset=4
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          i32.const 0
                          local.set 2
                          i32.const 0
                          local.set 1
                        end
                        i32.const 1056
                        local.get 1
                        i32.store
                        i32.const 1068
                        local.get 2
                        i32.store
                        local.get 0
                        i32.const 8
                        i32.add
                        local.set 0
                        br 9 (;@1;)
                      end
                      local.get 8
                      i32.const 1060
                      i32.load
                      local.tee 2
                      i32.lt_u
                      if  ;; label = @10
                        i32.const 1060
                        local.get 2
                        local.get 8
                        i32.sub
                        local.tee 1
                        i32.store
                        i32.const 1072
                        i32.const 1072
                        i32.load
                        local.tee 0
                        local.get 8
                        i32.add
                        local.tee 2
                        i32.store
                        local.get 2
                        local.get 1
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get 0
                        local.get 8
                        i32.const 3
                        i32.or
                        i32.store offset=4
                        local.get 0
                        i32.const 8
                        i32.add
                        local.set 0
                        br 9 (;@1;)
                      end
                      i32.const 0
                      local.set 0
                      local.get 8
                      i32.const 47
                      i32.add
                      local.tee 4
                      block (result i32)  ;; label = @10
                        i32.const 1520
                        i32.load
                        if  ;; label = @11
                          i32.const 1528
                          i32.load
                          br 1 (;@10;)
                        end
                        i32.const 1532
                        i32.const -1
                        i32.store
                        i32.const 1536
                        i32.const -1
                        i32.store
                        i32.const 1524
                        i32.const 4096
                        i32.store
                        i32.const 1528
                        i32.const 4096
                        i32.store
                        i32.const 1520
                        local.get 10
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
                      local.tee 1
                      i32.add
                      local.tee 3
                      i32.const 0
                      local.get 1
                      i32.sub
                      local.tee 7
                      i32.and
                      local.tee 1
                      local.get 8
                      i32.le_u
                      br_if 8 (;@1;)
                      i32.const 1488
                      i32.load
                      local.tee 5
                      if  ;; label = @10
                        i32.const 1480
                        i32.load
                        local.tee 6
                        local.get 1
                        i32.add
                        local.tee 9
                        local.get 6
                        i32.le_u
                        br_if 9 (;@1;)
                        local.get 5
                        local.get 9
                        i32.lt_u
                        br_if 9 (;@1;)
                      end
                      block  ;; label = @10
                        i32.const 1492
                        i32.load8_u
                        i32.const 4
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  i32.const 1072
                                  i32.load
                                  local.tee 5
                                  if  ;; label = @16
                                    i32.const 1496
                                    local.set 0
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.tee 6
                                      local.get 5
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 6
                                        local.get 0
                                        i32.load offset=4
                                        i32.add
                                        i32.lt_u
                                        br_if 3 (;@15;)
                                      end
                                      local.get 0
                                      i32.load offset=8
                                      local.tee 0
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  i32.const 0
                                  call 3
                                  local.tee 2
                                  i32.const -1
                                  i32.eq
                                  br_if 3 (;@12;)
                                  local.get 1
                                  local.set 3
                                  local.get 8
                                  i32.const 1524
                                  i32.load
                                  local.tee 0
                                  i32.const 1
                                  i32.sub
                                  local.tee 5
                                  local.get 2
                                  i32.and
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    local.get 2
                                    i32.sub
                                    local.get 2
                                    local.get 5
                                    i32.add
                                    i32.const 0
                                    local.get 0
                                    i32.sub
                                    i32.and
                                    i32.add
                                  else
                                    local.get 3
                                  end
                                  local.tee 3
                                  i32.ge_u
                                  br_if 3 (;@12;)
                                  i32.const 1488
                                  i32.load
                                  local.tee 0
                                  if  ;; label = @16
                                    i32.const 1480
                                    i32.load
                                    local.tee 5
                                    local.get 3
                                    i32.add
                                    local.tee 7
                                    local.get 5
                                    i32.le_u
                                    br_if 4 (;@12;)
                                    local.get 0
                                    local.get 7
                                    i32.lt_u
                                    br_if 4 (;@12;)
                                  end
                                  local.get 3
                                  call 3
                                  local.tee 0
                                  local.get 2
                                  i32.ne
                                  br_if 1 (;@14;)
                                  br 5 (;@10;)
                                end
                                local.get 3
                                local.get 2
                                i32.sub
                                local.get 7
                                i32.and
                                local.tee 3
                                call 3
                                local.tee 2
                                local.get 0
                                i32.load
                                local.get 0
                                i32.load offset=4
                                i32.add
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 2
                                local.set 0
                              end
                              local.get 0
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 8
                              i32.const 48
                              i32.add
                              local.get 3
                              i32.le_u
                              if  ;; label = @14
                                local.get 0
                                local.set 2
                                br 4 (;@10;)
                              end
                              i32.const 1528
                              i32.load
                              local.tee 2
                              local.get 4
                              local.get 3
                              i32.sub
                              i32.add
                              i32.const 0
                              local.get 2
                              i32.sub
                              i32.and
                              local.tee 2
                              call 3
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 3
                              i32.add
                              local.set 3
                              local.get 0
                              local.set 2
                              br 3 (;@10;)
                            end
                            local.get 2
                            i32.const -1
                            i32.ne
                            br_if 2 (;@10;)
                          end
                          i32.const 1492
                          i32.const 1492
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                        end
                        local.get 1
                        call 3
                        local.set 2
                        i32.const 0
                        call 3
                        local.set 0
                        local.get 2
                        i32.const -1
                        i32.eq
                        br_if 5 (;@5;)
                        local.get 0
                        i32.const -1
                        i32.eq
                        br_if 5 (;@5;)
                        local.get 0
                        local.get 2
                        i32.le_u
                        br_if 5 (;@5;)
                        local.get 0
                        local.get 2
                        i32.sub
                        local.tee 3
                        local.get 8
                        i32.const 40
                        i32.add
                        i32.le_u
                        br_if 5 (;@5;)
                      end
                      i32.const 1480
                      i32.const 1480
                      i32.load
                      local.get 3
                      i32.add
                      local.tee 0
                      i32.store
                      i32.const 1484
                      i32.load
                      local.get 0
                      i32.lt_u
                      if  ;; label = @10
                        i32.const 1484
                        local.get 0
                        i32.store
                      end
                      block  ;; label = @10
                        i32.const 1072
                        i32.load
                        local.tee 4
                        if  ;; label = @11
                          i32.const 1496
                          local.set 0
                          loop  ;; label = @12
                            local.get 2
                            local.get 0
                            i32.load
                            local.tee 1
                            local.get 0
                            i32.load offset=4
                            local.tee 5
                            i32.add
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 0
                            i32.load offset=8
                            local.tee 0
                            br_if 0 (;@12;)
                          end
                          br 4 (;@7;)
                        end
                        i32.const 1064
                        i32.load
                        local.tee 0
                        i32.const 0
                        local.get 0
                        local.get 2
                        i32.le_u
                        select
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1064
                          local.get 2
                          i32.store
                        end
                        i32.const 0
                        local.set 0
                        i32.const 1500
                        local.get 3
                        i32.store
                        i32.const 1496
                        local.get 2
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
                        loop  ;; label = @11
                          local.get 0
                          i32.const 3
                          i32.shl
                          local.tee 1
                          i32.const 1088
                          i32.add
                          local.set 5
                          local.get 1
                          i32.const 1096
                          i32.add
                          local.get 5
                          i32.store
                          local.get 1
                          i32.const 1100
                          i32.add
                          local.get 5
                          i32.store
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          i32.const 32
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        i32.const 1060
                        local.get 3
                        i32.const 40
                        i32.sub
                        local.tee 0
                        i32.const -8
                        local.get 2
                        i32.sub
                        i32.const 7
                        i32.and
                        local.tee 1
                        i32.sub
                        local.tee 5
                        i32.store
                        i32.const 1072
                        local.get 1
                        local.get 2
                        i32.add
                        local.tee 1
                        i32.store
                        local.get 1
                        local.get 5
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get 0
                        local.get 2
                        i32.add
                        i32.const 40
                        i32.store offset=4
                        i32.const 1076
                        i32.const 1536
                        i32.load
                        i32.store
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 4
                      i32.le_u
                      br_if 2 (;@7;)
                      local.get 1
                      local.get 4
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get 0
                      i32.load offset=12
                      i32.const 8
                      i32.and
                      br_if 2 (;@7;)
                      local.get 0
                      local.get 3
                      local.get 5
                      i32.add
                      i32.store offset=4
                      i32.const 1072
                      local.get 4
                      i32.const -8
                      local.get 4
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee 0
                      i32.add
                      local.tee 1
                      i32.store
                      i32.const 1060
                      i32.const 1060
                      i32.load
                      local.get 3
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.sub
                      local.tee 0
                      i32.store
                      local.get 1
                      local.get 0
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 2
                      local.get 4
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 1076
                      i32.const 1536
                      i32.load
                      i32.store
                      br 3 (;@6;)
                    end
                    i32.const 0
                    local.set 0
                    br 6 (;@2;)
                  end
                  i32.const 0
                  local.set 0
                  br 4 (;@3;)
                end
                i32.const 1064
                i32.load
                local.get 2
                i32.gt_u
                if  ;; label = @7
                  i32.const 1064
                  local.get 2
                  i32.store
                end
                local.get 2
                local.get 3
                i32.add
                local.set 5
                i32.const 1496
                local.set 0
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    local.get 0
                    i32.load
                    local.tee 1
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.tee 0
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                  end
                  local.get 0
                  i32.load8_u offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                end
                i32.const 1496
                local.set 0
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 1
                    local.get 4
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      local.get 1
                      local.get 0
                      i32.load offset=4
                      i32.add
                      local.tee 5
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=8
                    local.set 0
                    br 1 (;@7;)
                  end
                end
                i32.const 1060
                local.get 3
                i32.const 40
                i32.sub
                local.tee 0
                i32.const -8
                local.get 2
                i32.sub
                i32.const 7
                i32.and
                local.tee 1
                i32.sub
                local.tee 7
                i32.store
                i32.const 1072
                local.get 1
                local.get 2
                i32.add
                local.tee 1
                i32.store
                local.get 1
                local.get 7
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 0
                local.get 2
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 1076
                i32.const 1536
                i32.load
                i32.store
                local.get 4
                local.get 5
                i32.const 39
                local.get 5
                i32.sub
                i32.const 7
                i32.and
                i32.add
                i32.const 47
                i32.sub
                local.tee 0
                local.get 0
                local.get 4
                i32.const 16
                i32.add
                i32.lt_u
                select
                local.tee 1
                i32.const 27
                i32.store offset=4
                i32.const 1504
                i32.load
                local.set 6
                local.get 1
                i32.const 1508
                i32.load
                local.set 0
                local.get 6
                i32.store offset=16
                local.get 1
                local.get 0
                i32.store offset=20
                i32.const 1496
                i32.load
                local.set 6
                local.get 1
                i32.const 1500
                i32.load
                local.set 0
                local.get 6
                i32.store offset=8
                local.get 1
                local.get 0
                i32.store offset=12
                i32.const 1504
                local.get 1
                i32.const 8
                i32.add
                i32.store
                i32.const 1500
                local.get 3
                i32.store
                i32.const 1496
                local.get 2
                i32.store
                i32.const 1508
                i32.const 0
                i32.store
                local.get 1
                i32.const 24
                i32.add
                local.set 0
                loop  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.store offset=4
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 2
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 2
                  local.get 5
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 1
                local.get 4
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                local.get 4
                local.get 1
                local.get 4
                i32.sub
                local.tee 2
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 1
                local.get 2
                i32.store
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const -8
                    i32.and
                    i32.const 1088
                    i32.add
                    local.set 0
                    block (result i32)  ;; label = @9
                      i32.const 1048
                      i32.load
                      local.tee 1
                      i32.const 1
                      local.get 2
                      i32.const 3
                      i32.shr_u
                      i32.shl
                      local.tee 2
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1048
                        local.get 1
                        local.get 2
                        i32.or
                        i32.store
                        local.get 0
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=8
                    end
                    local.set 1
                    local.get 0
                    local.get 4
                    i32.store offset=8
                    local.get 1
                    local.get 4
                    i32.store offset=12
                    i32.const 8
                    local.set 3
                    i32.const 12
                    br 1 (;@7;)
                  end
                  i32.const 31
                  local.set 0
                  local.get 4
                  local.get 2
                  i32.const 16777215
                  i32.le_u
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.const 38
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.clz
                    local.tee 0
                    i32.sub
                    i32.shr_u
                    i32.const 1
                    i32.and
                    local.get 0
                    i32.const 1
                    i32.shl
                    i32.sub
                    i32.const 62
                    i32.add
                  else
                    local.get 0
                  end
                  local.tee 0
                  i32.store offset=28
                  local.get 4
                  i32.const 0
                  i32.store offset=16
                  local.get 4
                  i32.const 0
                  i32.store offset=20
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.const 1352
                  i32.add
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 1052
                      i32.load
                      local.tee 5
                      i32.const 1
                      local.get 0
                      i32.shl
                      local.tee 3
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1052
                        local.get 3
                        local.get 5
                        i32.or
                        i32.store
                        local.get 1
                        local.get 4
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 25
                      local.get 0
                      i32.const 1
                      i32.shr_u
                      i32.sub
                      i32.const 0
                      local.get 0
                      i32.const 31
                      i32.ne
                      select
                      i32.shl
                      local.set 0
                      local.get 1
                      i32.load
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        local.tee 1
                        i32.load offset=4
                        i32.const -8
                        i32.and
                        local.get 2
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 0
                        i32.const 29
                        i32.shr_u
                        local.set 5
                        local.get 0
                        i32.const 1
                        i32.shl
                        local.set 0
                        local.get 1
                        local.get 5
                        i32.const 4
                        i32.and
                        i32.add
                        local.tee 3
                        i32.load offset=16
                        local.tee 5
                        br_if 0 (;@10;)
                      end
                      local.get 3
                      local.get 4
                      i32.store offset=16
                    end
                    local.get 4
                    local.get 1
                    i32.store offset=24
                    local.get 4
                    local.tee 1
                    local.set 0
                    i32.const 12
                    local.set 3
                    i32.const 8
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 0
                  local.get 4
                  i32.store offset=12
                  local.get 1
                  local.get 4
                  i32.store offset=8
                  local.get 4
                  local.get 0
                  i32.store offset=8
                  i32.const 0
                  local.set 0
                  i32.const 12
                  local.set 3
                  i32.const 24
                end
                local.set 2
                local.get 3
                local.get 4
                i32.add
                local.get 1
                i32.store
                local.get 2
                local.get 4
                i32.add
                local.get 0
                i32.store
              end
              i32.const 1060
              i32.load
              local.tee 0
              local.get 8
              i32.le_u
              br_if 0 (;@5;)
              i32.const 1060
              local.get 0
              local.get 8
              i32.sub
              local.tee 1
              i32.store
              i32.const 1072
              i32.const 1072
              i32.load
              local.tee 0
              local.get 8
              i32.add
              local.tee 2
              i32.store
              local.get 2
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 8
              i32.const 3
              i32.or
              i32.store offset=4
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              br 4 (;@1;)
            end
            i32.const 1044
            i32.const 48
            i32.store
            i32.const 0
            local.set 0
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 0
          i32.load offset=4
          local.get 3
          i32.add
          i32.store offset=4
          local.get 2
          i32.const -8
          local.get 2
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee 6
          local.get 8
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 1
          i32.const -8
          local.get 1
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee 3
          local.get 6
          local.get 8
          i32.add
          local.tee 4
          i32.sub
          local.set 7
          block  ;; label = @4
            i32.const 1072
            i32.load
            local.get 3
            i32.eq
            if  ;; label = @5
              i32.const 1072
              local.get 4
              i32.store
              i32.const 1060
              i32.const 1060
              i32.load
              local.get 7
              i32.add
              local.tee 0
              i32.store
              local.get 4
              local.get 0
              i32.const 1
              i32.or
              i32.store offset=4
              br 1 (;@4;)
            end
            i32.const 1068
            i32.load
            local.get 3
            i32.eq
            if  ;; label = @5
              i32.const 1068
              local.get 4
              i32.store
              i32.const 1056
              i32.const 1056
              i32.load
              local.get 7
              i32.add
              local.tee 0
              i32.store
              local.get 4
              local.get 0
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 4
              i32.add
              local.get 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=4
            local.tee 0
            i32.const 3
            i32.and
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 0
              i32.const -8
              i32.and
              local.set 9
              local.get 3
              i32.load offset=12
              local.set 2
              block  ;; label = @6
                local.get 0
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  local.tee 1
                  local.get 2
                  i32.eq
                  if  ;; label = @8
                    i32.const 1048
                    i32.const 1048
                    i32.load
                    i32.const -2
                    local.get 0
                    i32.const 3
                    i32.shr_u
                    call 7
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 2
                  i32.store offset=12
                  local.get 2
                  local.get 1
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=24
                local.set 8
                block  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=8
                    local.tee 0
                    local.get 2
                    i32.store offset=12
                    local.get 2
                    local.get 0
                    i32.store offset=8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=20
                    local.tee 0
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.const 20
                      i32.add
                    else
                      local.get 3
                      i32.load offset=16
                      local.tee 0
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 16
                      i32.add
                    end
                    local.set 1
                    loop  ;; label = @9
                      local.get 1
                      local.set 5
                      local.get 0
                      local.tee 2
                      i32.const 20
                      i32.add
                      local.set 1
                      local.get 0
                      i32.load offset=20
                      local.tee 0
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 16
                      i32.add
                      local.set 1
                      local.get 2
                      i32.load offset=16
                      local.tee 0
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 2
                end
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.load offset=28
                  local.tee 0
                  i32.const 2
                  i32.shl
                  i32.const 1352
                  i32.add
                  local.tee 1
                  i32.load
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.store
                    local.get 2
                    br_if 1 (;@7;)
                    i32.const 1052
                    i32.const 1052
                    i32.load
                    i32.const -2
                    local.get 0
                    call 7
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 3
                    local.get 8
                    i32.load offset=16
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      local.get 2
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 2
                    i32.store offset=20
                  end
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                local.get 8
                i32.store offset=24
                local.get 3
                i32.load offset=16
                local.tee 0
                if  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.store offset=16
                  local.get 0
                  local.get 2
                  i32.store offset=24
                end
                local.get 3
                i32.load offset=20
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 0
                i32.store offset=20
                local.get 0
                local.get 2
                i32.store offset=24
              end
              local.get 7
              local.get 9
              i32.add
              local.set 7
              local.get 3
              local.get 9
              i32.add
              local.tee 3
              i32.load offset=4
            else
              local.get 0
            end
            local.set 0
            local.get 3
            local.get 0
            i32.const -2
            i32.and
            i32.store offset=4
            local.get 4
            local.get 7
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 4
            local.get 7
            i32.add
            local.get 7
            i32.store
            local.get 7
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 7
              i32.const -8
              i32.and
              i32.const 1088
              i32.add
              local.set 0
              block (result i32)  ;; label = @6
                i32.const 1048
                i32.load
                local.tee 1
                i32.const 1
                local.get 7
                i32.const 3
                i32.shr_u
                i32.shl
                local.tee 2
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 1048
                  local.get 1
                  local.get 2
                  i32.or
                  i32.store
                  local.get 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=8
              end
              local.set 1
              local.get 0
              local.get 4
              i32.store offset=8
              local.get 1
              local.get 4
              i32.store offset=12
              local.get 4
              local.get 0
              i32.store offset=12
              local.get 4
              local.get 1
              i32.store offset=8
              br 1 (;@4;)
            end
            i32.const 31
            local.set 2
            local.get 4
            local.get 7
            i32.const 16777215
            i32.le_u
            if (result i32)  ;; label = @5
              local.get 7
              i32.const 38
              local.get 7
              i32.const 8
              i32.shr_u
              i32.clz
              local.tee 0
              i32.sub
              i32.shr_u
              i32.const 1
              i32.and
              local.get 0
              i32.const 1
              i32.shl
              i32.sub
              i32.const 62
              i32.add
            else
              local.get 2
            end
            local.tee 2
            i32.store offset=28
            local.get 4
            i32.const 0
            i32.store offset=16
            local.get 4
            i32.const 0
            i32.store offset=20
            local.get 2
            i32.const 2
            i32.shl
            i32.const 1352
            i32.add
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1052
                i32.load
                local.tee 1
                i32.const 1
                local.get 2
                i32.shl
                local.tee 5
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 1052
                  local.get 1
                  local.get 5
                  i32.or
                  i32.store
                  local.get 0
                  local.get 4
                  i32.store
                  br 1 (;@6;)
                end
                local.get 7
                i32.const 25
                local.get 2
                i32.const 1
                i32.shr_u
                i32.sub
                i32.const 0
                local.get 2
                i32.const 31
                i32.ne
                select
                i32.shl
                local.set 2
                local.get 0
                i32.load
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.tee 0
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.get 7
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 29
                  i32.shr_u
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.set 2
                  local.get 0
                  local.get 1
                  i32.const 4
                  i32.and
                  i32.add
                  local.tee 5
                  i32.load offset=16
                  local.tee 1
                  br_if 0 (;@7;)
                end
                local.get 5
                local.get 4
                i32.store offset=16
              end
              local.get 4
              local.get 0
              i32.store offset=24
              local.get 4
              local.get 4
              i32.store offset=12
              local.get 4
              local.get 4
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.tee 1
            local.get 4
            i32.store offset=12
            local.get 0
            local.get 4
            i32.store offset=8
            local.get 4
            i32.const 0
            i32.store offset=24
            local.get 4
            local.get 0
            i32.store offset=12
            local.get 4
            local.get 1
            i32.store offset=8
          end
          local.get 6
          i32.const 8
          i32.add
          local.set 0
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 1
            i32.const 2
            i32.shl
            i32.const 1352
            i32.add
            local.tee 2
            i32.load
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.store
              local.get 0
              br_if 1 (;@4;)
              i32.const 1052
              i32.const -2
              local.get 1
              call 7
              local.get 7
              i32.and
              local.tee 7
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 6
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 6
                local.get 0
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 6
              local.get 0
              i32.store offset=20
            end
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 6
          i32.store offset=24
          local.get 5
          i32.load offset=16
          local.tee 1
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store offset=16
            local.get 1
            local.get 0
            i32.store offset=24
          end
          local.get 5
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.store offset=20
          local.get 1
          local.get 0
          i32.store offset=24
        end
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 5
            local.get 4
            local.get 8
            i32.add
            local.tee 0
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 0
            local.get 5
            i32.add
            local.tee 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 5
          local.get 8
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 5
          local.get 8
          i32.add
          local.tee 3
          local.get 4
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 3
          local.get 4
          i32.add
          local.get 4
          i32.store
          local.get 4
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const -8
            i32.and
            i32.const 1088
            i32.add
            local.set 0
            block (result i32)  ;; label = @5
              i32.const 1048
              i32.load
              local.tee 1
              i32.const 1
              local.get 4
              i32.const 3
              i32.shr_u
              i32.shl
              local.tee 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1048
                local.get 1
                local.get 2
                i32.or
                i32.store
                local.get 0
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=8
            end
            local.set 1
            local.get 0
            local.get 3
            i32.store offset=8
            local.get 1
            local.get 3
            i32.store offset=12
            local.get 3
            local.get 0
            i32.store offset=12
            local.get 3
            local.get 1
            i32.store offset=8
            br 1 (;@3;)
          end
          i32.const 31
          local.set 0
          local.get 3
          local.get 4
          i32.const 16777215
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 38
            local.get 4
            i32.const 8
            i32.shr_u
            i32.clz
            local.tee 0
            i32.sub
            i32.shr_u
            i32.const 1
            i32.and
            local.get 0
            i32.const 1
            i32.shl
            i32.sub
            i32.const 62
            i32.add
          else
            local.get 0
          end
          local.tee 0
          i32.store offset=28
          local.get 3
          i32.const 0
          i32.store offset=16
          local.get 3
          i32.const 0
          i32.store offset=20
          local.get 0
          i32.const 2
          i32.shl
          i32.const 1352
          i32.add
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 1
              local.get 0
              i32.shl
              local.tee 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1052
                local.get 2
                local.get 7
                i32.or
                i32.store
                local.get 1
                local.get 3
                i32.store
                local.get 3
                local.get 1
                i32.store offset=24
                br 1 (;@5;)
              end
              local.get 4
              i32.const 25
              local.get 0
              i32.const 1
              i32.shr_u
              i32.sub
              i32.const 0
              local.get 0
              i32.const 31
              i32.ne
              select
              i32.shl
              local.set 0
              local.get 1
              i32.load
              local.set 1
              loop  ;; label = @6
                local.get 1
                local.tee 2
                i32.load offset=4
                i32.const -8
                i32.and
                local.get 4
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.const 29
                i32.shr_u
                local.set 1
                local.get 0
                i32.const 1
                i32.shl
                local.set 0
                local.get 2
                local.get 1
                i32.const 4
                i32.and
                i32.add
                local.tee 7
                i32.load offset=16
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 3
              i32.store offset=16
              local.get 3
              local.get 2
              i32.store offset=24
            end
            local.get 3
            local.get 3
            i32.store offset=12
            local.get 3
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.tee 0
          local.get 3
          i32.store offset=12
          local.get 2
          local.get 3
          i32.store offset=8
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 3
          local.get 0
          i32.store offset=8
        end
        local.get 5
        i32.const 8
        i32.add
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 9
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=28
          local.tee 1
          i32.const 2
          i32.shl
          i32.const 1352
          i32.add
          local.tee 5
          i32.load
          local.get 2
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.store
            local.get 0
            br_if 1 (;@3;)
            i32.const 1052
            i32.const -2
            local.get 1
            call 7
            local.get 11
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            local.get 9
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 9
              local.get 0
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 9
            local.get 0
            i32.store offset=20
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.store offset=24
        local.get 2
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 1
          local.get 0
          i32.store offset=24
        end
        local.get 2
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store offset=20
        local.get 1
        local.get 0
        i32.store offset=24
      end
      block  ;; label = @2
        local.get 4
        i32.const 15
        i32.le_u
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 8
          i32.add
          local.tee 0
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 0
          local.get 2
          i32.add
          local.tee 0
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 2
        local.get 8
        i32.const 3
        i32.or
        i32.store offset=4
        local.get 2
        local.get 8
        i32.add
        local.tee 5
        local.get 4
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 4
        local.get 5
        i32.add
        local.get 4
        i32.store
        local.get 6
        if  ;; label = @3
          local.get 6
          i32.const -8
          i32.and
          i32.const 1088
          i32.add
          local.set 0
          i32.const 1068
          i32.load
          local.set 1
          block (result i32)  ;; label = @4
            i32.const 1
            local.get 6
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee 7
            local.get 3
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1048
              local.get 3
              local.get 7
              i32.or
              i32.store
              local.get 0
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
          end
          local.set 3
          local.get 0
          local.get 1
          i32.store offset=8
          local.get 3
          local.get 1
          i32.store offset=12
          local.get 1
          local.get 0
          i32.store offset=12
          local.get 1
          local.get 3
          i32.store offset=8
        end
        i32.const 1068
        local.get 5
        i32.store
        i32.const 1056
        local.get 4
        i32.store
      end
      local.get 2
      i32.const 8
      i32.add
      local.set 0
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;3;) (type 0) (param i32) (result i32)
    (local i32 i32)
    i32.const 1040
    i32.load
    local.tee 1
    local.get 0
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 2
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      local.get 0
      local.get 1
      i32.le_u
      select
      i32.eqz
      if  ;; label = @2
        local.get 0
        memory.size
        i32.const 16
        i32.shl
        i32.le_u
        br_if 1 (;@1;)
      end
      i32.const 1044
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 1040
    local.get 0
    i32.store
    local.get 1
    return)
  (func (;4;) (type 2) (param i32)
    local.get 0
    global.set 0)
  (func (;5;) (type 1) (result i32)
    (local i32)
    global.get 0
    return)
  (func (;6;) (type 0) (param i32) (result i32)
    local.get 0
    if  ;; label = @1
      i32.const 31
      local.get 0
      i32.const 1
      i32.sub
      local.get 0
      i32.xor
      i32.clz
      i32.sub
      return
    end
    i32.const 32
    return)
  (func (;7;) (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const -1
    local.get 1
    i32.const 31
    i32.and
    local.tee 2
    i32.shr_u
    local.get 0
    i32.and
    local.get 2
    i32.shl
    i32.const -1
    i32.const 0
    local.get 1
    i32.sub
    i32.const 31
    i32.and
    local.tee 1
    i32.shl
    local.get 0
    i32.and
    local.get 1
    i32.shr_u
    i32.or
    return)
  (table (;0;) 1 1 funcref)
  (memory (;0;) 258 258)
  (global (;0;) (mut i32) (i32.const 67088))
  (global (;1;) i32 (i32.const 67088))
  (global (;2;) (mut i32) (i32.const 0))
  (global (;3;) (mut i32) (i32.const 0))
  (global (;4;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "eval_base64_fixed" (func 0))
  (export "__indirect_function_table" (table 0))
  (export "malloc" (func 2))
  (export "__heap_base" (global 1))
  (export "_emscripten_stack_restore" (func 4))
  (export "emscripten_stack_get_current" (func 5))
  (data (;0;) (i32.const 1024) "Hello, World!!!")
  (data (;1;) (i32.const 1040) "\10\06\01"))
