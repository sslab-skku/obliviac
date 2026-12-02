(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (result i32)))
  (type (;2;) (func (param i32 i32 i32) (result i32)))
  (type (;3;) (func (param i32)))
  (type (;4;) (func (param i32 i32) (result i32)))
  (type (;5;) (func (param i32 i32 i32 i32) (result i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 8
          i32.const 12
          i32.add
          local.set 7
          i32.const 0
          local.set 3
          i32.const 64
          local.set 4
          i32.const 96
          local.set 1
          loop  ;; label = @4
            local.get 4
            i32.load8_u offset=2
            local.set 2
            local.get 4
            i32.load8_u offset=1
            local.set 5
            local.get 1
            local.get 4
            i32.load8_u
            local.tee 6
            i32.const 2
            i32.shr_u
            call 1
            i32.store8
            local.get 1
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
            local.get 1
            local.get 5
            i32.const 2
            i32.shl
            i32.const 60
            i32.and
            local.get 2
            i32.const 6
            i32.shr_u
            i32.or
            call 1
            i32.store8 offset=2
            local.get 1
            local.get 2
            i32.const 63
            i32.and
            call 1
            i32.store8 offset=3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            i32.const 3
            i32.add
            local.set 4
            local.get 3
            i32.const 3
            i32.add
            local.tee 3
            i32.const 15
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 3
          i32.const 15
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 4
            i32.load8_u
            local.set 5
            i32.const 0
            local.set 2
            local.get 3
            i32.const 1
            i32.add
            i32.const 15
            i32.ge_u
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 4
              i32.load8_u offset=1
            end
            local.set 2
            local.get 1
            local.get 5
            i32.const 252
            i32.and
            i32.const 2
            i32.shr_u
            call 1
            i32.store8
            local.get 1
            local.get 5
            i32.const 4
            i32.shl
            i32.const 48
            i32.and
            local.get 2
            i32.const 4
            i32.shr_u
            i32.or
            call 1
            i32.store8 offset=1
            i32.const 61
            local.set 4
            local.get 3
            if (result i32)  ;; label = @5
              local.get 4
            else
              local.get 2
              i32.const 2
              i32.shl
              i32.const 60
              i32.and
              call 1
            end
            local.set 4
            local.get 1
            i32.const 61
            i32.store8 offset=3
            local.get 1
            local.get 4
            i32.store8 offset=2
            local.get 1
            i32.const 4
            i32.add
          else
            local.get 1
          end
          local.tee 1
          i32.const 96
          i32.sub
          i32.store
          local.get 1
          i32.const 0
          i32.store8
          i32.const 0
          local.set 1
          block (result i32)  ;; label = @4
            local.get 8
            i32.const 8
            i32.add
            local.set 10
            i32.const 0
            local.set 3
            i32.const 0
            local.set 5
            i32.const 96
            local.set 9
            block  ;; label = @5
              block (result i32)  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 8
                  i32.load offset=12
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 4
                        i32.ge_u
                        if  ;; label = @11
                          i32.const 0
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 96
                        i32.add
                        i32.load8_u
                        i32.const 32
                        i32.eq
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 4
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          i32.ne
                          if  ;; label = @12
                            local.get 1
                            i32.const 96
                            i32.add
                            i32.load8_u
                            i32.const 32
                            i32.eq
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 4
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 4
                      i32.eq
                      if  ;; label = @10
                        local.get 4
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 96
                      i32.add
                      local.tee 2
                      i32.load8_s
                      local.set 6
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              local.get 1
                              i32.sub
                              i32.const 2
                              i32.lt_u
                              br_if 0 (;@13;)
                              local.get 6
                              i32.const 13
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 2
                              i32.const 1
                              i32.add
                              i32.load8_u
                              i32.const 10
                              i32.eq
                              br_if 3 (;@10;)
                              i32.const 13
                              local.set 6
                              local.get 7
                              i32.eqz
                              br_if 1 (;@12;)
                              i32.const -44
                              br 9 (;@4;)
                            end
                            local.get 6
                            i32.const 10
                            i32.eq
                            br_if 2 (;@10;)
                            i32.const -44
                            local.set 2
                            local.get 7
                            local.get 6
                            i32.const 0
                            i32.lt_s
                            i32.or
                            br_if 7 (;@5;)
                            local.get 6
                            i32.const 61
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            i32.const 2
                            i32.le_u
                            br_if 1 (;@11;)
                            br 7 (;@5;)
                          end
                          i32.const -44
                          local.set 2
                          local.get 3
                          br_if 6 (;@5;)
                          i32.const 0
                          local.set 3
                          local.get 6
                          i32.const 255
                          i32.and
                          call 2
                          i32.const 0
                          i32.lt_s
                          br_if 6 (;@5;)
                        end
                        local.get 5
                        i32.const 1
                        i32.add
                        local.set 5
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 4
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                  end
                  i32.const 0
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const -42
                  local.get 5
                  i32.const 3
                  i32.shr_u
                  i32.const 6
                  i32.mul
                  local.get 3
                  i32.sub
                  local.get 5
                  i32.const 7
                  i32.and
                  i32.const 6
                  i32.mul
                  i32.const 7
                  i32.add
                  i32.const 3
                  i32.shr_u
                  i32.add
                  local.tee 3
                  i32.const 32
                  i32.gt_u
                  br_if 1 (;@6;)
                  drop
                  i32.const 128
                  local.set 2
                  local.get 1
                  if  ;; label = @8
                    i32.const 0
                    local.set 5
                    i32.const 0
                    local.set 7
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        i32.load8_u
                        local.tee 4
                        i32.const 10
                        i32.sub
                        local.tee 6
                        i32.const 22
                        i32.le_u
                        i32.const 0
                        i32.const 1
                        local.get 6
                        i32.shl
                        i32.const 4194313
                        i32.and
                        select
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 6
                        i32.shl
                        local.set 3
                        block  ;; label = @11
                          local.get 4
                          i32.const 61
                          i32.eq
                          if  ;; label = @12
                            local.get 5
                            i32.const 1
                            i32.add
                            local.set 5
                            br 1 (;@11;)
                          end
                          local.get 4
                          call 2
                          local.get 3
                          i32.or
                          local.set 3
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        i32.const 4
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 3
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        i32.const 0
                        local.set 7
                        local.get 5
                        i32.const 1
                        i32.gt_u
                        if  ;; label = @11
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 3
                        i32.const 8
                        i32.shr_u
                        i32.store8 offset=1
                        local.get 5
                        if  ;; label = @11
                          local.get 2
                          i32.const 2
                          i32.add
                          local.set 2
                          i32.const 1
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 3
                        i32.store8 offset=2
                        local.get 2
                        i32.const 3
                        i32.add
                        local.set 2
                        i32.const 0
                        local.set 5
                      end
                      local.get 9
                      i32.const 1
                      i32.add
                      local.set 9
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 1
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.const 128
                  i32.sub
                end
                local.set 3
                i32.const 0
              end
              local.set 2
              local.get 10
              local.get 3
              i32.store
            end
            local.get 2
          end
          local.tee 1
          br_if 2 (;@1;)
          local.get 11
          i32.const 1
          i32.add
          local.tee 11
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 128
      i32.load
      local.set 1
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 1
    return)
  (func (;1;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 16321
    i32.add
    i32.const 63
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.const 47
    i32.and
    local.get 0
    i32.const 16322
    i32.add
    i32.const 62
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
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
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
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
    local.get 0
    i32.const 17
    i32.add
    local.get 0
    i32.const 65489
    i32.add
    i32.const 47
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const 20
    i32.add
    local.get 0
    i32.const 65493
    i32.add
    i32.const 43
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const 5
    i32.add
    local.get 0
    i32.const 65488
    i32.add
    i32.const 57
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const 70
    i32.sub
    local.get 0
    i32.const 65439
    i32.add
    i32.const 122
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get 0
    i32.const -64
    i32.add
    local.get 0
    i32.const 65471
    i32.add
    i32.const 90
    local.get 0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    i32.or
    i32.or
    i32.or
    i32.or
    i32.const 24
    i32.shl
    i32.const 16777216
    i32.sub
    i32.const 24
    i32.shr_s
    return)
  (func (;3;) (type 1) (result i32)
    i32.const 176
    return)
  (func (;4;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 160
      i32.load
      local.tee 1
      local.get 0
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 2
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 2
        i32.const 0
        local.get 1
        local.get 3
        i32.ge_u
        select
        br_if 0 (;@2;)
        local.get 3
        memory.size
        i32.const 16
        i32.shl
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 160
        local.get 3
        i32.store
        local.get 1
        br 1 (;@1;)
      end
      i32.const 176
      i32.const 48
      i32.store
      i32.const -1
    end
    local.tee 3
    i32.const -1
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      local.get 3
      i32.add
      local.tee 2
      i32.const 16
      i32.sub
      local.tee 1
      i32.const 16
      i32.store offset=12
      local.get 1
      i32.const 16
      i32.store
      block  ;; label = @2
        block (result i32)  ;; label = @3
          i32.const 1216
          i32.load
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=8
          else
            i32.const 0
          end
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            i32.const -2
            i32.and
            i32.sub
            local.tee 4
            i32.const 4
            i32.sub
            i32.load
            local.set 5
            local.get 0
            local.get 2
            i32.store offset=8
            i32.const -16
            local.get 4
            local.get 5
            i32.const -2
            i32.and
            i32.sub
            local.tee 0
            i32.load
            local.get 0
            i32.add
            i32.const 4
            i32.sub
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            drop
            local.get 0
            i32.load offset=4
            local.tee 2
            local.get 0
            i32.load offset=8
            i32.store offset=8
            local.get 0
            i32.load offset=8
            local.get 2
            i32.store offset=4
            local.get 0
            local.get 1
            local.get 0
            i32.sub
            local.tee 1
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          i32.const 16
          i32.store offset=12
          local.get 3
          i32.const 16
          i32.store
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 3
          local.get 0
          i32.store offset=4
          i32.const 1216
          local.get 3
          i32.store
          i32.const 16
        end
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        local.get 0
        i32.sub
        local.tee 1
        i32.store
      end
      local.get 1
      i32.const -4
      i32.and
      local.get 0
      i32.add
      i32.const 4
      i32.sub
      local.get 1
      i32.const 1
      i32.or
      i32.store
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load
        i32.const 8
        i32.sub
        local.tee 1
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.sub
          br 1 (;@2;)
        end
        local.get 1
        i32.const 29
        local.get 1
        i32.clz
        local.tee 2
        i32.sub
        i32.shr_u
        i32.const 4
        i32.xor
        local.get 2
        i32.const 2
        i32.shl
        i32.sub
        i32.const 110
        i32.add
        local.tee 4
        local.get 1
        i32.const 4095
        i32.le_u
        br_if 0 (;@2;)
        drop
        i32.const 63
        local.get 1
        i32.const 30
        local.get 2
        i32.sub
        i32.shr_u
        i32.const 2
        i32.xor
        local.get 2
        i32.const 1
        i32.shl
        i32.sub
        i32.const 71
        i32.add
        local.tee 1
        local.get 1
        i32.const 63
        i32.ge_u
        select
      end
      local.tee 1
      i32.const 4
      i32.shl
      local.tee 2
      i32.const 192
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      i32.const 200
      i32.add
      local.tee 2
      i32.load
      i32.store offset=8
      local.get 2
      local.get 0
      i32.store
      local.get 0
      i32.load offset=8
      local.get 0
      i32.store offset=4
      i32.const 1224
      i32.load
      local.set 2
      i32.const 1228
      i32.load
      local.set 4
      local.get 1
      i32.const 31
      i32.and
      local.set 5
      local.get 1
      i32.const 63
      i32.and
      i32.const 32
      i32.ge_u
      if (result i32)  ;; label = @2
        i32.const 1
        local.get 5
        i32.shl
        local.set 0
        i32.const 0
      else
        i32.const 1
        local.get 5
        i32.shl
        i32.const 1
        i32.sub
        i32.const 1
        i32.const 32
        local.get 5
        i32.sub
        i32.shr_u
        i32.and
        local.set 0
        i32.const 1
        local.get 5
        i32.shl
      end
      local.set 1
      i32.const 1224
      local.get 2
      local.get 1
      i32.or
      i32.store
      i32.const 1228
      local.get 0
      local.get 4
      i32.or
      i32.store
      i32.const 0
    else
      local.get 4
    end
    drop
    local.get 3
    i32.const -1
    i32.ne
    return)
  (func (;5;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    local.tee 3
    i32.add
    i32.const 1
    i32.sub
    i32.const 0
    local.get 1
    i32.sub
    i32.and
    local.tee 4
    local.get 2
    i32.add
    local.get 0
    i32.load
    local.tee 1
    local.get 0
    i32.add
    i32.const 4
    i32.sub
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 0
      i32.load offset=8
      i32.store offset=8
      local.get 0
      i32.load offset=8
      local.get 5
      i32.store offset=4
      local.get 3
      local.get 4
      i32.ne
      if  ;; label = @2
        local.get 4
        local.get 3
        i32.sub
        local.tee 3
        local.get 0
        local.get 0
        i32.const 4
        i32.sub
        i32.load
        i32.const -2
        i32.and
        i32.sub
        local.tee 5
        i32.load
        i32.add
        local.set 4
        local.get 5
        local.get 4
        i32.store
        local.get 4
        i32.const -4
        i32.and
        local.get 5
        i32.add
        i32.const 4
        i32.sub
        local.get 4
        i32.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        local.get 3
        i32.sub
        local.tee 1
        i32.store
      end
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 24
        i32.add
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          local.get 2
          i32.sub
          i32.const 8
          i32.sub
          local.tee 1
          i32.store
          local.get 1
          i32.const -4
          i32.and
          local.get 5
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.const 1
          i32.or
          i32.store
          local.get 5
          block (result i32)  ;; label = @4
            local.get 5
            i32.load
            i32.const 8
            i32.sub
            local.tee 1
            i32.const 127
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 3
              i32.shr_u
              i32.const 1
              i32.sub
              br 1 (;@4;)
            end
            local.get 1
            i32.const 29
            local.get 1
            i32.clz
            local.tee 3
            i32.sub
            i32.shr_u
            i32.const 4
            i32.xor
            local.get 3
            i32.const 2
            i32.shl
            i32.sub
            i32.const 110
            i32.add
            local.tee 4
            local.get 1
            i32.const 4095
            i32.le_u
            br_if 0 (;@4;)
            drop
            i32.const 63
            local.get 1
            i32.const 30
            local.get 3
            i32.sub
            i32.shr_u
            i32.const 2
            i32.xor
            local.get 3
            i32.const 1
            i32.shl
            i32.sub
            i32.const 71
            i32.add
            local.tee 1
            local.get 1
            i32.const 63
            i32.ge_u
            select
          end
          local.tee 1
          i32.const 4
          i32.shl
          local.tee 3
          i32.const 192
          i32.add
          i32.store offset=4
          local.get 5
          local.get 3
          i32.const 200
          i32.add
          local.tee 3
          i32.load
          i32.store offset=8
          local.get 3
          local.get 5
          i32.store
          local.get 5
          i32.load offset=8
          local.get 5
          i32.store offset=4
          i32.const 1224
          i32.load
          local.set 3
          i32.const 1228
          i32.load
          local.set 5
          local.get 1
          i32.const 31
          i32.and
          local.set 4
          local.get 1
          i32.const 63
          i32.and
          i32.const 32
          i32.ge_u
          if (result i32)  ;; label = @4
            i32.const 1
            local.get 4
            i32.shl
            local.set 1
            i32.const 0
          else
            i32.const 1
            local.get 4
            i32.shl
            i32.const 1
            i32.sub
            i32.const 1
            i32.const 32
            local.get 4
            i32.sub
            i32.shr_u
            i32.and
            local.set 1
            i32.const 1
            local.get 4
            i32.shl
          end
          local.set 4
          i32.const 1224
          local.get 3
          local.get 4
          i32.or
          i32.store
          i32.const 1228
          local.get 1
          local.get 5
          i32.or
          i32.store
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          local.tee 1
          i32.store
          local.get 1
          i32.const -4
          i32.and
          local.get 0
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
      end
      local.get 0
      i32.const 4
      i32.add
    else
      i32.const 0
    end
    return)
  (func (;6;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 8
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const -57
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            i32.const 8
            local.get 9
            local.get 9
            i32.const 8
            i32.le_u
            select
            local.set 9
            i32.const 1228
            i32.load
            local.tee 2
            local.set 6
            i32.const 1224
            i32.load
            local.tee 7
            local.set 11
            block (result i32)  ;; label = @5
              i32.const 8
              local.get 0
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              local.get 0
              i32.const 8
              i32.le_u
              select
              local.tee 0
              i32.const 127
              i32.le_u
              if  ;; label = @6
                local.get 0
                i32.const 3
                i32.shr_u
                i32.const 1
                i32.sub
                br 1 (;@5;)
              end
              local.get 0
              i32.const 29
              local.get 0
              i32.clz
              local.tee 1
              i32.sub
              i32.shr_u
              i32.const 4
              i32.xor
              local.get 1
              i32.const 2
              i32.shl
              i32.sub
              i32.const 110
              i32.add
              local.tee 3
              local.get 0
              i32.const 4095
              i32.le_u
              br_if 0 (;@5;)
              drop
              i32.const 63
              local.get 0
              i32.const 30
              local.get 1
              i32.sub
              i32.shr_u
              i32.const 2
              i32.xor
              local.get 1
              i32.const 1
              i32.shl
              i32.sub
              i32.const 71
              i32.add
              local.tee 1
              local.get 1
              i32.const 63
              i32.ge_u
              select
            end
            local.tee 8
            local.tee 4
            i32.const 31
            i32.and
            local.set 5
            local.get 4
            i32.const 63
            i32.and
            i32.const 32
            i32.ge_u
            if (result i32)  ;; label = @5
              i32.const 0
              local.set 3
              local.get 2
              local.get 5
              i32.shr_u
            else
              local.get 2
              local.get 5
              i32.shr_u
              local.set 3
              i32.const 1
              local.get 5
              i32.shl
              i32.const 1
              i32.sub
              local.get 2
              i32.and
              i32.const 32
              local.get 5
              i32.sub
              i32.shl
              local.get 11
              local.get 5
              i32.shr_u
              i32.or
            end
            local.tee 10
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 3
                local.tee 1
                i32.or
                if (result i32)  ;; label = @7
                  loop  ;; label = @8
                    local.get 10
                    local.set 6
                    local.get 1
                    local.tee 2
                    local.set 3
                    local.get 10
                    local.get 2
                    call 12
                    local.tee 10
                    local.set 7
                    global.get 7
                    local.tee 1
                    local.set 2
                    local.get 6
                    local.set 4
                    local.get 7
                    local.tee 11
                    i32.const 31
                    i32.and
                    local.set 5
                    local.get 11
                    i32.const 63
                    i32.and
                    i32.const 32
                    i32.ge_u
                    if (result i32)  ;; label = @9
                      i32.const 0
                      local.set 2
                      local.get 3
                      local.get 5
                      i32.shr_u
                    else
                      local.get 3
                      local.get 5
                      i32.shr_u
                      local.set 2
                      i32.const 1
                      local.get 5
                      i32.shl
                      i32.const 1
                      i32.sub
                      local.get 3
                      i32.and
                      i32.const 32
                      local.get 5
                      i32.sub
                      i32.shl
                      local.get 4
                      local.get 5
                      i32.shr_u
                      i32.or
                    end
                    local.set 7
                    local.get 2
                    local.set 6
                    block (result i32)  ;; label = @9
                      local.get 10
                      local.get 8
                      i32.add
                      local.tee 8
                      i32.const 4
                      i32.shl
                      local.tee 2
                      i32.const 200
                      i32.add
                      i32.load
                      local.tee 1
                      local.get 2
                      i32.const 192
                      i32.add
                      local.tee 4
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        local.get 9
                        local.get 0
                        call 5
                        local.tee 3
                        br_if 7 (;@3;)
                        local.get 1
                        i32.load offset=4
                        local.tee 3
                        local.get 1
                        i32.load offset=8
                        i32.store offset=8
                        local.get 1
                        i32.load offset=8
                        local.get 3
                        i32.store offset=4
                        local.get 1
                        local.get 4
                        i32.store offset=8
                        local.get 1
                        local.get 2
                        i32.const 196
                        i32.add
                        local.tee 2
                        i32.load
                        i32.store offset=4
                        local.get 2
                        local.get 1
                        i32.store
                        local.get 1
                        i32.load offset=4
                        local.get 1
                        i32.store offset=8
                        local.get 8
                        i32.const 1
                        i32.add
                        local.set 8
                        local.get 6
                        local.set 2
                        local.get 7
                        local.set 3
                        local.get 2
                        i32.const 1
                        i32.shr_u
                        local.set 4
                        local.get 2
                        i32.const 1
                        i32.and
                        i32.const 31
                        i32.shl
                        local.get 3
                        i32.const 1
                        i32.shr_u
                        i32.or
                        local.set 1
                        local.get 4
                        br 1 (;@9;)
                      end
                      i32.const 1224
                      i32.load
                      local.set 2
                      i32.const 1228
                      i32.load
                      local.set 3
                      i32.const -2
                      i32.const -1
                      local.get 8
                      i32.const 0
                      call 13
                      local.set 1
                      global.get 7
                      local.set 4
                      i32.const 1224
                      local.get 2
                      local.get 1
                      i32.and
                      i32.store
                      i32.const 1228
                      local.get 3
                      local.get 4
                      i32.and
                      i32.store
                      local.get 7
                      i32.const 1
                      i32.xor
                      local.set 1
                      local.get 6
                    end
                    local.set 2
                    local.get 1
                    local.set 10
                    local.get 10
                    local.get 2
                    local.tee 1
                    i32.or
                    br_if 0 (;@8;)
                  end
                  i32.const 1228
                  i32.load
                  local.set 6
                  i32.const 1224
                  i32.load
                else
                  local.get 7
                end
                local.tee 7
                local.set 2
                local.get 2
                local.get 6
                i32.or
                if  ;; label = @7
                  i32.const 63
                  local.get 6
                  i32.clz
                  local.tee 4
                  i32.const 32
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.clz
                    i32.const 32
                    i32.add
                  else
                    local.get 4
                  end
                  i32.sub
                  local.tee 4
                  i32.const 4
                  i32.shl
                  local.tee 2
                  i32.const 200
                  i32.add
                  i32.load
                  local.set 1
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    local.get 7
                    i32.const 1073741824
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 99
                    local.set 8
                    local.get 1
                    local.get 2
                    i32.const 192
                    i32.add
                    local.tee 2
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 9
                      local.get 0
                      call 5
                      local.tee 3
                      br_if 6 (;@3;)
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.set 8
                      local.get 1
                      i32.load offset=8
                      local.tee 1
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.set 1
                  end
                  local.get 0
                  i32.const 48
                  i32.add
                  call 4
                  br_if 2 (;@5;)
                  local.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 1
                  local.get 4
                  i32.const 4
                  i32.shl
                  i32.const 192
                  i32.add
                  local.tee 2
                  i32.eq
                  br_if 5 (;@2;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 9
                    local.get 0
                    call 5
                    local.tee 3
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load offset=8
                    local.tee 1
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 5 (;@2;)
                end
              end
              local.get 0
              i32.const 48
              i32.add
              call 4
              i32.eqz
              br_if 3 (;@2;)
            end
            i32.const 0
            local.set 3
            local.get 9
            local.get 9
            i32.const 1
            i32.sub
            i32.and
            br_if 1 (;@3;)
            local.get 0
            i32.const -57
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        br 1 (;@1;)
      end
      i32.const 0
    end
    return)
  (func (;7;) (type 1) (result i32)
    global.get 0
    return)
  (func (;8;) (type 3) (param i32)
    local.get 0
    global.set 0)
  (func (;9;) (type 0) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (func (;10;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.shl
    i32.const 16711680
    i32.and
    local.get 0
    i32.const 24
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 0
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    return)
  (func (;11;) (type 0) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.shl
    local.get 0
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    return)
  (func (;12;) (type 4) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.or
    if  ;; label = @1
      i32.const 63
      local.get 0
      i32.const 1
      i32.sub
      local.get 0
      i32.xor
      local.set 2
      local.get 1
      local.get 1
      local.get 0
      i32.eqz
      i32.sub
      i32.xor
      i32.clz
      local.tee 0
      i32.const 32
      i32.eq
      if (result i32)  ;; label = @2
        local.get 2
        i32.clz
        i32.const 32
        i32.add
      else
        local.get 0
      end
      local.tee 0
      i32.sub
      local.set 2
      i32.const 0
      local.get 0
      i32.const 63
      i32.gt_u
      i32.sub
      global.set 7
      local.get 2
      return
    end
    i32.const 0
    global.set 7
    i32.const 64
    return)
  (func (;13;) (type 5) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.set 9
    local.get 2
    i32.const 63
    i32.and
    local.tee 10
    local.set 8
    local.get 8
    local.tee 6
    i32.const 31
    i32.and
    local.set 7
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const -1
      local.get 7
      i32.shr_u
    else
      i32.const -1
      local.get 7
      i32.shr_u
      local.set 4
      i32.const 1
      local.get 7
      i32.shl
      i32.const 1
      i32.sub
      i32.const 32
      local.get 7
      i32.sub
      i32.shl
      i32.const -1
      local.get 7
      i32.shr_u
      i32.or
    end
    local.set 6
    local.get 1
    local.get 4
    i32.and
    local.set 8
    local.get 9
    local.get 6
    i32.and
    local.set 4
    local.get 10
    local.tee 6
    i32.const 31
    i32.and
    local.set 7
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 4
      local.get 7
      i32.shl
      local.set 5
      i32.const 0
    else
      i32.const 1
      local.get 7
      i32.shl
      i32.const 1
      i32.sub
      local.get 4
      i32.const 32
      local.get 7
      i32.sub
      i32.shr_u
      i32.and
      local.get 8
      local.get 7
      i32.shl
      i32.or
      local.set 5
      local.get 4
      local.get 7
      i32.shl
    end
    local.set 9
    local.get 5
    local.set 10
    local.get 0
    local.set 8
    local.get 1
    local.set 0
    i32.const 0
    local.get 2
    local.tee 6
    i32.sub
    local.set 1
    local.get 1
    i32.const 63
    i32.and
    local.tee 2
    local.set 1
    i32.const 0
    local.tee 3
    local.set 5
    local.get 1
    local.tee 6
    i32.const 31
    i32.and
    local.set 4
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const -1
      local.get 4
      i32.shl
      local.set 5
      i32.const 0
    else
      i32.const 1
      local.get 4
      i32.shl
      i32.const 1
      i32.sub
      i32.const -1
      i32.const 32
      local.get 4
      i32.sub
      i32.shr_u
      i32.and
      i32.const -1
      local.get 4
      i32.shl
      i32.or
      local.set 5
      i32.const -1
      local.get 4
      i32.shl
    end
    local.set 1
    local.get 0
    local.get 5
    i32.and
    local.set 0
    local.get 8
    local.get 1
    i32.and
    local.set 5
    local.get 2
    i32.const 31
    i32.and
    local.set 4
    local.get 6
    i32.const 63
    i32.and
    i32.const 32
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 0
      local.set 8
      local.get 0
      local.get 4
      i32.shr_u
    else
      local.get 0
      local.get 4
      i32.shr_u
      local.set 8
      i32.const 1
      local.get 4
      i32.shl
      i32.const 1
      i32.sub
      local.get 0
      i32.and
      i32.const 32
      local.get 4
      i32.sub
      i32.shl
      local.get 5
      local.get 4
      i32.shr_u
      i32.or
    end
    local.set 0
    local.get 8
    local.set 5
    local.get 5
    local.get 10
    i32.or
    global.set 7
    local.get 0
    local.get 9
    i32.or
    return)
  (table (;0;) 1 1 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 9424))
  (global (;1;) i32 (i32.const 96))
  (global (;2;) i32 (i32.const 64))
  (global (;3;) i32 (i32.const 128))
  (global (;4;) i32 (i32.const 9424))
  (global (;5;) (mut i32) (i32.const 0))
  (global (;6;) (mut i32) (i32.const 0))
  (global (;7;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "out1" (global 1))
  (export "in" (global 2))
  (export "out2" (global 3))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 3))
  (export "malloc" (func 6))
  (export "htonl" (func 10))
  (export "htons" (func 11))
  (export "ntohs" (func 11))
  (export "__heap_base" (global 4))
  (export "stackSave" (func 7))
  (export "stackRestore" (func 8))
  (export "stackAlloc" (func 9))
  (data (;0;) (i32.const 64) "Hello, World!!!")
  (data (;1;) (i32.const 96) "PLACEHOLDER_STRING_32_CHARS_\00\00\00\00PLACEHOLDER_STRING_32_CHARS_\00\00\00\00\d0$"))
