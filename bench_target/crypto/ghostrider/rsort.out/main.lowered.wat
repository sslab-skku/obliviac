(module
  (type (;0;) (func (param i32) (result i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
        i32.const 1
        local.set 2
        i32.const 260
        local.set 5
        i32.const 63
        local.set 4
        i32.const 256
        i32.load
        local.set 1
        loop (result i32)  ;; label = @3
          local.get 4
          if (result i32)  ;; label = @4
            local.get 5
            i32.load
            local.tee 3
            local.get 1
            local.get 1
            local.get 3
            i32.lt_s
            select
            local.set 1
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br 1 (;@3;)
          else
            local.get 1
          end
        end
        local.set 10
        loop  ;; label = @3
          local.get 10
          local.get 2
          i32.div_s
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            local.set 5
            i32.const 64
            local.set 7
            i32.const 256
            local.set 8
            global.get 0
            i32.const 48
            i32.sub
            local.tee 1
            global.set 0
            local.get 1
            i32.const 256
            i32.sub
            local.tee 4
            global.set 0
            i32.const 40
            local.set 3
            local.get 1
            local.set 2
            loop (result i32)  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                i32.const 0
                i32.store8
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 3
                i32.const 1
                i32.sub
                local.set 3
                br 1 (;@5;)
              else
                local.get 1
              end
            end
            local.set 3
            i32.const 256
            local.set 2
            i32.const 64
            local.set 9
            i32.const 64
            local.set 1
            loop  ;; label = @5
              local.get 1
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.load
                local.get 5
                i32.div_s
                i32.const 10
                i32.rem_s
                i32.const 2
                i32.shl
                i32.add
                local.tee 6
                local.get 6
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 1
                i32.const 1
                i32.sub
                local.set 1
                br 1 (;@5;)
              else
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  i32.const 36
                  i32.eq
                  if  ;; label = @8
                    i32.const 508
                    local.set 1
                    loop  ;; label = @9
                      local.get 7
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 9
                          if  ;; label = @12
                            local.get 8
                            local.get 4
                            i32.load
                            i32.store
                            local.get 8
                            i32.const 4
                            i32.add
                            local.set 8
                            local.get 4
                            i32.const 4
                            i32.add
                            local.set 4
                            local.get 9
                            i32.const 1
                            i32.sub
                            local.set 9
                            br 1 (;@11;)
                          end
                        end
                        local.get 3
                        i32.const 48
                        i32.add
                        global.set 0
                      else
                        local.get 3
                        local.get 1
                        i32.load
                        local.tee 2
                        local.get 5
                        i32.div_s
                        i32.const 10
                        i32.rem_s
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 6
                        local.get 6
                        i32.load
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.store
                        local.get 4
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 2
                        i32.store
                        local.get 7
                        i32.const 1
                        i32.sub
                        local.set 7
                        local.get 1
                        i32.const 4
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                    end
                  else
                    local.get 1
                    local.get 3
                    i32.add
                    local.tee 2
                    i32.const 4
                    i32.add
                    local.tee 6
                    local.get 6
                    i32.load
                    local.get 2
                    i32.load
                    i32.add
                    i32.store
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                end
              end
            end
            local.get 5
            i32.const 10
            i32.mul
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br 1 (;@1;)
      else
        i32.const 0
        drop
      end
      i32.const 1234567890
    end
    drop
    i32.const 1234567890
    return)
  (memory (;0;) 1)
  (global (;0;) (mut i32) (i32.const 544))
  (global (;1;) i32 (i32.const 256))
  (global (;2;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "in" (global 1))
  (data (;0;) (i32.const 256) "\8d7\00\00\1aI\00\00<\f4\00\00vs\00\00\0b\c4\00\00W\db\00\00\bf\a3\00\00\d3\18\00\00a\aa\00\00\18\81\00\00\00\8b\00\00I\a9\00\00\d6,\00\00\92\e2\00\00+\5c\00\00\d9\9b\00\006\bb\00\00\a9\82\00\00\84\bd\00\00\da}\00\00\c4p\00\000'\00\00nU\00\00ZP\00\00\8a\ad\00\00\e9\ce\00\00\c4\0b\00\00\b7\82\00\00*$\00\00\88\a1\00\00\c50\00\00\fdK\00\00\12}\00\00\9f`\00\00\13.\00\00\9b\0c\00\00\7f\19\00\00\f0\c1\00\00\09a\00\00\960\00\00\14\8e\00\00\dcy\00\00\f8_\00\00\f6\d5\00\00]\a4\00\00D>\00\00\d1\bf\00\00\1c\b6\00\00JF\00\00\a4\e5\00\00H\8d\00\00m\ab\00\00\f9\e1\00\00\fc\c1\00\00\f2\0e\00\00\9c\cf\00\00\02S\00\00\fdp\00\00\91\b8\00\00\80\d9\00\00\bd\b9\00\00\a2\f4\00\00\91\eb\00\00\b2\d5"))
