(module
  (type (;0;) (func (param i32) (result i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 9
    global.set 0
    loop  ;; label = @1
      local.get 2
      i32.const 20
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 9
        i32.add
        local.get 2
        i32.const 1
        i32.shr_u
        i32.const 320
        i32.add
        i32.load8_u
        local.tee 3
        i32.const 15
        i32.and
        local.get 3
        i32.const 4
        i32.shr_u
        local.get 2
        i32.const 1
        i32.and
        select
        i32.store8
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.set 0
    loop (result i32)  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 9
        local.set 2
        i32.const 0
        local.set 1
        i32.const 0
        local.set 3
        i32.const 0
        local.set 6
        global.get 0
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        loop  ;; label = @3
          local.get 1
          i32.const 16
          i32.eq
          if  ;; label = @4
            local.get 8
            local.set 5
            loop  ;; label = @5
              local.get 6
              i32.const 4
              i32.ne
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 3
                local.set 4
                loop  ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 5
                    i32.add
                    local.tee 7
                    local.get 7
                    i32.load8_u
                    local.get 2
                    local.get 4
                    i32.const 20
                    i32.div_u
                    i32.const -20
                    i32.mul
                    i32.add
                    local.get 1
                    i32.add
                    i32.load8_u
                    i32.xor
                    i32.store8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                end
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 5
                i32.const 4
                i32.add
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            local.get 8
            local.set 2
            i32.const 0
            local.set 6
            global.get 0
            i32.const 16
            i32.sub
            local.set 10
            loop  ;; label = @5
              local.get 6
              i32.const 4
              i32.ne
              if  ;; label = @6
                i32.const 0
                local.set 1
                i32.const 256
                local.set 7
                loop  ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.eq
                  if  ;; label = @8
                    block  ;; label = @9
                      i32.const 0
                      local.set 4
                      local.get 10
                      i32.const 12
                      i32.add
                      local.set 3
                      loop  ;; label = @10
                        local.get 4
                        i32.const 16
                        i32.eq
                        br_if 1 (;@9;)
                        local.get 2
                        local.get 4
                        i32.add
                        local.get 3
                        i32.load8_u
                        i32.store8
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                  else
                    i32.const 0
                    local.set 4
                    local.get 2
                    local.set 3
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 4
                      i32.const 4
                      i32.ne
                      if  ;; label = @10
                        local.get 4
                        local.get 7
                        i32.add
                        i32.load8_u
                        local.get 3
                        i32.load8_u
                        i32.const 30
                        i32.shl
                        i32.const 24
                        i32.shr_s
                        i32.const 7
                        i32.shr_u
                        i32.and
                        i32.const 15
                        i32.and
                        local.get 5
                        i32.xor
                        local.set 5
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                    end
                    local.get 10
                    i32.const 12
                    i32.add
                    local.get 1
                    i32.add
                    local.get 5
                    i32.store8
                    local.get 7
                    i32.const 4
                    i32.add
                    local.set 7
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            local.get 8
            i32.const 16
            i32.add
            global.set 0
          else
            local.get 8
            local.get 1
            i32.const 252
            i32.and
            i32.add
            local.get 1
            i32.const 3
            i32.and
            i32.or
            local.get 1
            i32.const 1
            i32.shr_u
            i32.const 344
            i32.add
            i32.load8_u
            local.tee 5
            i32.const 15
            i32.and
            local.get 5
            i32.const 4
            i32.shr_u
            local.get 1
            i32.const 1
            i32.and
            select
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br 1 (;@1;)
      else
        local.get 9
        i32.const 256
        i32.add
        global.set 0
        i32.const 0
        drop
      end
      i32.const 1234567890
    end
    drop
    i32.const 1234567890
    return)
  (memory (;0;) 1)
  (global (;0;) (mut i32) (i32.const 384))
  (global (;1;) i32 (i32.const 320))
  (global (;2;) i32 (i32.const 344))
  (global (;3;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "in_key" (global 1))
  (export "in" (global 2))
  (data (;0;) (i32.const 256) "\04\01\02\02\08\06\05\06\0b\0e\0a\09\02\02\0f\0b")
  (data (;1;) (i32.const 320) "\f8\12~\00\00\00l~\81\93\a5\b7\c9\da\ec\fe\112St\95\b6\d7\f8"))
