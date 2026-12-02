(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func))
  (type (;2;) (func (param i32)))
  (type (;3;) (func (result i32)))
  (type (;4;) (func (param i32 i32) (result i32)))
  (func (;0;) (type 1)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 272
    i32.load
    i32.store offset=12
    local.get 0
    i32.load offset=12
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call_indirect (type 1)
    end
    unreachable)
  (func (;1;) (type 2) (param i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 1
    i32.load offset=12
    i32.const -7
    i32.and
    i32.const 1
    i32.ne
    if  ;; label = @1
      call 0
      unreachable
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  (func (;2;) (type 0) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    local.get 0
    i32.store offset=12
    i32.const 0
    local.get 1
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
    local.get 1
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
    local.get 1
    i32.load offset=12
    i32.const 26
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 0
    local.get 1
    i32.load offset=12
    i32.const 65
    i32.add
    i32.and
    local.get 1
    i32.load offset=12
    i32.const 71
    i32.add
    local.get 0
    i32.const 255
    i32.xor
    local.get 1
    i32.load offset=12
    i32.const 52
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 0
    i32.and
    i32.and
    i32.or
    local.get 1
    i32.load offset=12
    i32.const 4
    i32.sub
    local.get 1
    i32.load offset=12
    i32.const 62
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get 0
    i32.const 255
    i32.xor
    i32.and
    i32.and
    i32.or
    i32.or
    i32.or
    return)
  (func (;3;) (type 0) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    local.get 0
    i32.store offset=12
    i32.const 0
    local.get 1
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
    local.get 1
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
    local.get 1
    i32.load offset=12
    i32.const 26
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 0
    local.get 1
    i32.load offset=12
    i32.const 65
    i32.add
    i32.and
    local.get 1
    i32.load offset=12
    i32.const 71
    i32.add
    local.get 0
    i32.const 255
    i32.xor
    local.get 1
    i32.load offset=12
    i32.const 52
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 0
    i32.and
    i32.and
    i32.or
    local.get 1
    i32.load offset=12
    i32.const 4
    i32.sub
    local.get 1
    i32.load offset=12
    i32.const 62
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get 0
    i32.const 255
    i32.xor
    i32.and
    i32.and
    i32.or
    i32.or
    i32.or
    return)
  (func (;4;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1234567789
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 1
        global.set 0
        local.get 1
        local.get 5
        i32.const 48
        i32.add
        i32.store offset=56
        local.get 1
        i32.const 32
        i32.store offset=52
        local.get 1
        i32.const 256
        i32.store offset=48
        local.get 1
        i32.const 16
        i32.store offset=44
        local.get 1
        i32.const 1
        i32.store offset=40
        local.get 1
        i32.const 0
        i32.store offset=36
        local.get 1
        i32.const 0
        i32.store offset=28
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load offset=40
        call 1
        local.get 1
        local.get 1
        i32.load offset=44
        i32.const 3
        i32.div_u
        i32.store offset=20
        local.get 1
        local.get 1
        i32.load offset=44
        local.get 1
        i32.load offset=20
        i32.const 3
        i32.mul
        i32.sub
        i32.store offset=16
        local.get 1
        local.get 1
        i32.load offset=20
        i32.const 2
        i32.shl
        i32.store offset=32
        local.get 1
        i32.load offset=16
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=40
            i32.const 2
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=32
              i32.const 4
              i32.add
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=32
            local.get 1
            i32.load offset=16
            i32.const 1
            i32.shr_u
            i32.const 2
            i32.add
            i32.add
            i32.store offset=32
          end
        end
        local.get 1
        i32.load offset=52
        local.get 1
        i32.load offset=32
        i32.le_u
        if  ;; label = @3
          call 0
          unreachable
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=40
          i32.const 4
          i32.and
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=24
              local.get 1
              i32.load offset=44
              i32.lt_u
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                i32.const 8
                i32.shl
                local.set 2
                local.get 1
                i32.load offset=48
                local.set 3
                local.get 1
                local.get 1
                i32.load offset=24
                local.tee 4
                i32.const 1
                i32.add
                i32.store offset=24
                local.get 1
                local.get 3
                local.get 4
                i32.add
                i32.load8_u
                local.get 2
                i32.add
                i32.store offset=12
                local.get 1
                local.get 1
                i32.load offset=36
                i32.const 8
                i32.add
                i32.store offset=36
                loop  ;; label = @7
                  local.get 1
                  i32.load offset=36
                  i32.const 6
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load offset=36
                    i32.const 6
                    i32.sub
                    i32.store offset=36
                    local.get 1
                    i32.load offset=12
                    local.get 1
                    i32.load offset=36
                    i32.shr_u
                    i32.const 63
                    i32.and
                    call 2
                    local.set 2
                    local.get 1
                    i32.load offset=56
                    local.set 3
                    local.get 1
                    local.get 1
                    i32.load offset=28
                    local.tee 4
                    i32.const 1
                    i32.add
                    i32.store offset=28
                    local.get 3
                    local.get 4
                    i32.add
                    local.get 2
                    i32.store8
                    br 1 (;@7;)
                  end
                end
                br 1 (;@5;)
              end
            end
            local.get 1
            i32.load offset=36
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              i32.const 6
              local.get 1
              i32.load offset=36
              i32.sub
              i32.shl
              i32.const 63
              i32.and
              call 2
              local.set 2
              local.get 1
              i32.load offset=56
              local.set 3
              local.get 1
              local.get 1
              i32.load offset=28
              local.tee 4
              i32.const 1
              i32.add
              i32.store offset=28
              local.get 3
              local.get 4
              i32.add
              local.get 2
              i32.store8
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load offset=44
            i32.lt_u
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              i32.const 8
              i32.shl
              local.set 2
              local.get 1
              i32.load offset=48
              local.set 3
              local.get 1
              local.get 1
              i32.load offset=24
              local.tee 4
              i32.const 1
              i32.add
              i32.store offset=24
              local.get 1
              local.get 3
              local.get 4
              i32.add
              i32.load8_u
              local.get 2
              i32.add
              i32.store offset=12
              local.get 1
              local.get 1
              i32.load offset=36
              i32.const 8
              i32.add
              i32.store offset=36
              loop  ;; label = @6
                local.get 1
                i32.load offset=36
                i32.const 6
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=36
                  i32.const 6
                  i32.sub
                  i32.store offset=36
                  local.get 1
                  i32.load offset=12
                  local.get 1
                  i32.load offset=36
                  i32.shr_u
                  i32.const 63
                  i32.and
                  call 3
                  local.set 2
                  local.get 1
                  i32.load offset=56
                  local.set 3
                  local.get 1
                  local.get 1
                  i32.load offset=28
                  local.tee 4
                  i32.const 1
                  i32.add
                  i32.store offset=28
                  local.get 3
                  local.get 4
                  i32.add
                  local.get 2
                  i32.store8
                  br 1 (;@6;)
                end
              end
              br 1 (;@4;)
            end
          end
          local.get 1
          i32.load offset=36
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            i32.const 6
            local.get 1
            i32.load offset=36
            i32.sub
            i32.shl
            i32.const 63
            i32.and
            call 3
            local.set 2
            local.get 1
            i32.load offset=56
            local.set 3
            local.get 1
            local.get 1
            i32.load offset=28
            local.tee 4
            i32.const 1
            i32.add
            i32.store offset=28
            local.get 3
            local.get 4
            i32.add
            local.get 2
            i32.store8
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.get 1
          i32.load offset=32
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=60
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.load offset=28
            local.get 1
            i32.load offset=32
            i32.lt_u
            if  ;; label = @5
              local.get 1
              i32.load offset=56
              local.set 2
              local.get 1
              local.get 1
              i32.load offset=28
              local.tee 3
              i32.const 1
              i32.add
              i32.store offset=28
              local.get 2
              local.get 3
              i32.add
              i32.const 61
              i32.store8
              br 1 (;@4;)
            end
          end
          loop  ;; label = @4
            local.get 1
            i32.load offset=56
            local.set 2
            local.get 1
            local.get 1
            i32.load offset=28
            local.tee 3
            i32.const 1
            i32.add
            i32.store offset=28
            local.get 2
            local.get 3
            i32.add
            i32.const 0
            i32.store8
            local.get 1
            i32.load offset=28
            local.get 1
            i32.load offset=52
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 1
          i32.load offset=56
          i32.store offset=60
        end
        local.get 1
        i32.load offset=60
        local.set 2
        local.get 1
        i32.const -64
        i32.sub
        global.set 0
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const -1
          local.set 6
          br 2 (;@1;)
        end
        global.get 0
        i32.const -64
        i32.add
        local.tee 1
        global.set 0
        local.get 1
        local.get 5
        i32.const 16
        i32.add
        i32.store offset=60
        local.get 1
        i32.const 32
        i32.store offset=56
        local.get 1
        local.get 5
        i32.const 48
        i32.add
        i32.store offset=52
        local.get 1
        i32.const 32
        i32.store offset=48
        local.get 1
        i32.const 0
        i32.store offset=44
        local.get 1
        local.get 5
        i32.const 12
        i32.add
        i32.store offset=40
        local.get 1
        local.get 5
        i32.const 8
        i32.add
        i32.store offset=36
        local.get 1
        i32.const 1
        i32.store offset=32
        local.get 1
        i32.const 0
        i32.store offset=28
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.load offset=32
        call 1
        local.get 1
        local.get 1
        i32.load offset=32
        i32.const 4
        i32.and
        i32.store offset=16
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load offset=48
            i32.ge_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=52
            local.get 1
            i32.load offset=24
            i32.add
            i32.load8_u
            i32.store8 offset=3
            block  ;; label = @5
              local.get 1
              i32.load offset=16
              if  ;; label = @6
                global.get 0
                i32.const 16
                i32.sub
                local.tee 2
                local.get 1
                i32.load8_s offset=3
                i32.store offset=12
                local.get 2
                i32.const 0
                local.get 2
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
                local.get 2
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
                local.get 2
                i32.load offset=12
                i32.const 4
                i32.add
                local.get 2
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
                local.get 2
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
                local.get 2
                i32.load offset=12
                i32.const 65
                i32.sub
                local.tee 3
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.const 90
                local.get 2
                i32.load offset=12
                i32.sub
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i32.const 255
                i32.xor
                i32.and
                local.get 3
                i32.and
                local.get 2
                i32.load offset=12
                i32.const 71
                i32.sub
                local.get 2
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
                local.get 2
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
                br 1 (;@5;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 2
              local.get 1
              i32.load8_s offset=3
              i32.store offset=12
              local.get 2
              i32.const 0
              local.get 2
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
              local.get 2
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
              local.get 2
              i32.load offset=12
              i32.const 4
              i32.add
              local.get 2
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
              local.get 2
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
              local.get 2
              i32.load offset=12
              i32.const 65
              i32.sub
              local.tee 3
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.const 90
              local.get 2
              i32.load offset=12
              i32.sub
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 255
              i32.xor
              i32.and
              local.get 3
              i32.and
              local.get 2
              i32.load offset=12
              i32.const 71
              i32.sub
              local.get 2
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
              local.get 2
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
            local.get 1
            local.get 2
            i32.load offset=8
            i32.const 0
            local.get 2
            i32.load offset=12
            i32.const 65
            i32.xor
            i32.sub
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 0
            local.get 2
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
            local.get 1
            i32.load offset=4
            i32.const 255
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load offset=44
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=44
              local.get 1
              i32.load8_s offset=3
              call 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=24
              i32.const 1
              i32.add
              i32.store offset=24
              br 2 (;@3;)
            end
            local.get 1
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load offset=8
            i32.const 6
            i32.shl
            i32.add
            i32.store offset=8
            local.get 1
            local.get 1
            i32.load offset=28
            i32.const 6
            i32.add
            i32.store offset=28
            local.get 1
            i32.load offset=28
            i32.const 8
            i32.ge_u
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=28
              i32.const 8
              i32.sub
              i32.store offset=28
              local.get 1
              i32.load offset=20
              local.get 1
              i32.load offset=56
              i32.ge_u
              if  ;; label = @6
                i32.const 276
                i32.const 34
                i32.store
                local.get 1
                i32.const -1
                i32.store offset=12
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=28
              i32.shr_u
              i32.const 255
              i32.and
              local.set 2
              local.get 1
              i32.load offset=60
              local.set 3
              local.get 1
              local.get 1
              i32.load offset=20
              local.tee 4
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 3
              local.get 4
              i32.add
              local.get 2
              i32.store8
            end
            local.get 1
            local.get 1
            i32.load offset=24
            i32.const 1
            i32.add
            i32.store offset=24
            br 1 (;@3;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            i32.const 4
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 1
              local.get 1
              i32.load offset=28
              i32.shl
              i32.const 1
              i32.sub
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            i32.const -1
            i32.store offset=12
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=32
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=52
            local.set 3
            local.get 1
            i32.load offset=48
            local.set 4
            local.get 1
            i32.load offset=44
            local.set 7
            local.get 1
            i32.load offset=28
            i32.const 1
            i32.shr_u
            local.set 8
            global.get 0
            i32.const 32
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            local.get 3
            i32.store offset=24
            local.get 2
            local.get 4
            i32.store offset=20
            local.get 2
            local.get 1
            i32.const 24
            i32.add
            i32.store offset=16
            local.get 2
            local.get 7
            i32.store offset=12
            local.get 2
            local.get 8
            i32.store offset=8
            block  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load offset=8
                if  ;; label = @7
                  local.get 2
                  i32.load offset=16
                  i32.load
                  local.get 2
                  i32.load offset=20
                  i32.ge_u
                  if  ;; label = @8
                    i32.const 276
                    i32.const 34
                    i32.store
                    local.get 2
                    i32.const -1
                    i32.store offset=28
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=24
                  local.get 2
                  i32.load offset=16
                  i32.load
                  i32.add
                  i32.load8_s
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    i32.const 61
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=8
                      i32.const 1
                      i32.sub
                      i32.store offset=8
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=12
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=12
                        local.get 2
                        i32.load offset=4
                        call 6
                        br_if 1 (;@9;)
                      end
                      i32.const 276
                      i32.const 22
                      i32.store
                      local.get 2
                      i32.const -1
                      i32.store offset=28
                      br 4 (;@5;)
                    end
                  end
                  local.get 2
                  i32.load offset=16
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 1 (;@6;)
                end
              end
              local.get 2
              i32.const 0
              i32.store offset=28
            end
            local.get 2
            i32.load offset=28
            local.set 3
            local.get 2
            i32.const 32
            i32.add
            global.set 0
            local.get 1
            local.get 3
            i32.store offset=12
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=44
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=24
              local.get 1
              i32.load offset=48
              i32.lt_u
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=44
                local.get 1
                i32.load offset=52
                local.get 1
                i32.load offset=24
                i32.add
                i32.load8_s
                call 6
                i32.const 0
                i32.ne
              else
                i32.const 0
              end
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=24
                i32.const 1
                i32.add
                i32.store offset=24
                br 1 (;@5;)
              end
            end
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=36
          if  ;; label = @4
            local.get 1
            i32.load offset=36
            local.get 1
            i32.load offset=52
            local.get 1
            i32.load offset=24
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load offset=48
          i32.ne
          if  ;; label = @4
            i32.const 276
            i32.const 22
            i32.store
            local.get 1
            i32.const -1
            i32.store offset=12
          end
        end
        local.get 1
        i32.load offset=40
        if  ;; label = @3
          local.get 1
          i32.load offset=40
          local.get 1
          i32.load offset=20
          i32.store
        end
        local.get 1
        i32.load offset=12
        local.set 2
        local.get 1
        i32.const -64
        i32.sub
        global.set 0
        local.get 2
        if  ;; label = @3
          i32.const -3
          local.set 6
          br 2 (;@1;)
        end
        local.get 5
        i32.load offset=12
        i32.const 16
        i32.eq
        if  ;; label = @3
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 0
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
      end
      i32.const -4
      local.set 6
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0
    local.get 6
    return)
  (func (;5;) (type 3) (result i32)
    i32.const 276
    return)
  (func (;6;) (type 4) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 255
        i32.and
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.const 3
          i32.and
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.load8_u
              local.tee 2
              i32.eqz
              local.get 2
              local.get 1
              i32.const 255
              i32.and
              i32.eq
              i32.or
              br_if 3 (;@2;)
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              i32.const 3
              i32.and
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 2
            i32.const -1
            i32.xor
            local.get 2
            i32.const 16843009
            i32.sub
            i32.and
            i32.const -2139062144
            i32.and
            br_if 0 (;@4;)
            local.get 3
            i32.const 16843009
            i32.mul
            local.set 3
            loop  ;; label = @5
              local.get 2
              local.get 3
              i32.xor
              local.tee 2
              i32.const -1
              i32.xor
              local.get 2
              i32.const 16843009
              i32.sub
              i32.and
              i32.const -2139062144
              i32.and
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=4
              local.set 2
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 2
              i32.const 16843009
              i32.sub
              local.get 2
              i32.const -1
              i32.xor
              i32.and
              i32.const -2139062144
              i32.and
              i32.eqz
              br_if 0 (;@5;)
            end
          end
          loop  ;; label = @4
            local.get 0
            local.tee 2
            i32.load8_u
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 3
              local.get 1
              i32.const 255
              i32.and
              i32.ne
              br_if 1 (;@4;)
            end
          end
          local.get 2
          br 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          local.get 0
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.const 3
            i32.and
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load8_u
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.const 3
                i32.and
                br_if 0 (;@6;)
              end
            end
            loop  ;; label = @5
              local.get 2
              local.tee 3
              i32.const 4
              i32.add
              local.set 2
              local.get 3
              i32.load
              local.tee 4
              i32.const -1
              i32.xor
              local.get 4
              i32.const 16843009
              i32.sub
              i32.and
              i32.const -2139062144
              i32.and
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 3
            local.get 0
            i32.sub
            local.tee 2
            local.get 4
            i32.const 255
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            drop
            loop  ;; label = @5
              local.get 3
              i32.load8_u offset=1
              local.set 4
              local.get 3
              i32.const 1
              i32.add
              local.tee 2
              local.set 3
              local.get 4
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 0
          i32.sub
        end
        local.get 0
        i32.add
        br 1 (;@1;)
      end
      local.get 0
    end
    local.tee 0
    i32.const 0
    local.get 0
    i32.load8_u
    local.get 1
    i32.const 255
    i32.and
    i32.eq
    select
    return)
  (func (;7;) (type 3) (result i32)
    global.get 0
    return)
  (func (;8;) (type 2) (param i32)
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
  (table (;0;) 1 1 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 8480))
  (global (;1;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 4))
  (export "__errno_location" (func 5))
  (export "__indirect_function_table" (table 0))
  (export "stackSave" (func 7))
  (export "stackRestore" (func 8))
  (export "stackAlloc" (func 9))
  (data (;0;) (i32.const 256) "\01\02\03\04\05\06\07\08\09\0a\0b\0c\0d\0e\0f\10"))
