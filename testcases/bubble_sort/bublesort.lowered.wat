(module
  (type (;0;) (func))
  (type (;1;) (func (param i32 i32)))
  (type (;2;) (func (result i32)))
  (func (;0;) (type 0)
    nop)
  (func (;1;) (type 1) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 1
    i32.sub
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 6
    loop  ;; label = @1
      local.get 4
      local.get 6
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.set 5
        local.get 0
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            if  ;; label = @5
              local.get 1
              i32.load
              local.tee 7
              local.get 1
              i32.const 4
              i32.add
              local.tee 2
              i32.load
              local.tee 8
              i32.le_s
              br_if 1 (;@4;)
              local.get 1
              local.get 8
              i32.store
              local.get 1
              i32.const 4
              i32.add
              local.get 7
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            br 3 (;@1;)
          end
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 2
          local.set 1
          br 0 (;@3;)
        end
        unreachable
      end
    end)
  (func (;2;) (type 2) (result i32)
    (local i32)
    i32.const 1024
    i32.const 7
    call 1
    i32.const 1024
    i32.load
    return)
  (memory (;0;) 2)
  (global (;0;) i32 (i32.const 1024))
  (global (;1;) i32 (i32.const 1024))
  (global (;2;) i32 (i32.const 1052))
  (global (;3;) i32 (i32.const 1024))
  (global (;4;) i32 (i32.const 66592))
  (global (;5;) i32 (i32.const 0))
  (global (;6;) i32 (i32.const 1))
  (global (;7;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "__wasm_call_ctors" (func 0))
  (export "bubbleSort" (func 1))
  (export "_start" (func 2))
  (export "arr" (global 0))
  (export "__dso_handle" (global 1))
  (export "__data_end" (global 2))
  (export "__global_base" (global 3))
  (export "__heap_base" (global 4))
  (export "__memory_base" (global 5))
  (export "__table_base" (global 6))
  (data (;0;) (i32.const 1024) "@\00\00\00\22\00\00\00\19\00\00\00\0c\00\00\00\16\00\00\00\0b\00\00\00Z"))
