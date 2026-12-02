(module
  (type (;0;) (func (param i32 i32 i32) (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (param i32) (result i32)))
  (type (;3;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;4;) (func (param i32)))
  (type (;5;) (func (result i32)))
  (type (;6;) (func (param i32 i32 i32 i32)))
  (type (;7;) (func (param i32 i32 i32 i32 i32) (result i32)))
  (type (;8;) (func (param i32 i32 i32 i32 i32)))
  (func (;0;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.const 172
    call 35
    drop
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 32
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.const 1
    i32.store
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 6
    i32.const 16
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.const 1
    i32.store
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 6
    i32.const 0
    i32.store offset=8
    local.get 6
    i32.const 1
    i32.store
    local.get 6
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      local.get 4
      i32.const 20
      i32.add
      local.tee 5
      i32.const 65537
      call 5
      local.tee 1
      br_if 0 (;@1;)
      local.get 4
      i32.const 44
      i32.add
      local.tee 2
      call 30
      local.tee 1
      br_if 0 (;@1;)
      local.get 4
      i32.const 32
      i32.add
      local.set 8
      local.get 4
      i32.const 56
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 3
        call 30
        local.tee 1
        br_if 1 (;@1;)
        local.get 6
        i32.const 32
        i32.add
        local.get 2
        local.get 3
        call 21
        local.tee 1
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 32
            i32.add
            call 6
            i32.const 925
            i32.le_u
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=32
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              global.get 0
              i32.const 16
              i32.sub
              local.tee 1
              i32.const 8
              i32.add
              local.tee 9
              local.get 2
              i32.const 8
              i32.add
              local.tee 7
              i32.load
              i32.store
              local.get 2
              i32.load
              local.set 11
              local.get 1
              local.get 2
              i32.load offset=4
              local.set 10
              local.get 11
              i32.store
              local.get 1
              local.get 10
              i32.store offset=4
              local.get 7
              local.get 3
              i32.const 8
              i32.add
              local.tee 7
              i32.load
              i32.store
              local.get 3
              i32.load
              local.set 11
              local.get 2
              local.get 3
              i32.load offset=4
              local.set 10
              local.get 11
              i32.store
              local.get 2
              local.get 10
              i32.store offset=4
              local.get 7
              local.get 9
              i32.load
              i32.store
              local.get 1
              i32.load
              local.set 7
              local.get 3
              local.get 1
              i32.load offset=4
              local.set 10
              local.get 7
              i32.store
              local.get 3
              local.get 10
              i32.store offset=4
            end
            local.get 2
            local.get 2
            call 22
            local.tee 1
            br_if 3 (;@1;)
            local.get 3
            local.get 3
            call 22
            local.tee 1
            br_if 3 (;@1;)
            local.get 6
            i32.const 32
            i32.add
            local.get 2
            local.get 3
            call 23
            local.tee 1
            br_if 3 (;@1;)
            local.get 6
            i32.const 16
            i32.add
            local.get 5
            local.get 6
            i32.const 32
            i32.add
            call 27
            local.tee 1
            br_if 3 (;@1;)
            local.get 6
            i32.const 16
            i32.add
            i32.const 1
            call 18
            br_if 0 (;@4;)
            local.get 6
            i32.const 16
            i32.add
            local.get 2
            local.get 3
            call 27
            local.tee 1
            br_if 3 (;@1;)
            local.get 6
            i32.const 0
            local.get 6
            i32.const 32
            i32.add
            local.get 6
            i32.const 16
            i32.add
            call 12
            local.tee 1
            br_if 3 (;@1;)
            local.get 8
            local.get 5
            local.get 6
            call 29
            local.tee 1
            br_if 3 (;@1;)
            local.get 8
            call 6
            i32.const 1024
            i32.gt_u
            br_if 1 (;@3;)
          end
          local.get 2
          call 30
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      local.get 2
      call 11
      local.tee 1
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      call 11
      local.tee 1
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      local.get 2
      local.get 3
      call 23
      local.tee 1
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      call 7
      i32.store offset=4
      local.get 4
      i32.const 80
      i32.add
      local.set 7
      local.get 4
      i32.const 92
      i32.add
      local.set 9
      global.get 0
      i32.const 16
      i32.sub
      local.tee 5
      global.set 0
      local.get 5
      i32.const 0
      i32.store offset=8
      local.get 5
      i32.const 1
      i32.store
      local.get 5
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 4
        i32.const 68
        i32.add
        local.tee 10
        if  ;; label = @3
          local.get 5
          local.get 2
          call 22
          local.tee 1
          br_if 1 (;@2;)
          local.get 10
          local.get 8
          local.get 5
          call 24
          local.tee 1
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 7
          if  ;; label = @4
            local.get 5
            local.get 3
            call 22
            local.tee 1
            br_if 2 (;@2;)
            local.get 7
            local.get 8
            local.get 5
            call 24
            local.tee 1
            br_if 2 (;@2;)
            local.get 9
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 9
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 9
        local.get 3
        local.get 2
        call 29
        local.set 1
      end
      local.get 5
      call 2
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 1
      br_if 0 (;@1;)
      i32.const -16896
      local.set 2
      i32.const -16896
      local.set 5
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.get 4
        i32.const 8
        i32.add
        local.tee 1
        call 7
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        i32.const 1024
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        call 18
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.tee 3
        i32.load offset=4
        i32.const 5
        i32.shl
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=8
          i32.load
          i32.const 1
          i32.and
        else
          i32.const 0
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 20
        i32.add
        local.tee 1
        i32.const 0
        call 18
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        call 6
        i32.const 128
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        i32.const 5
        i32.shl
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.load
          i32.const 1
          i32.and
        else
          i32.const 0
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call 6
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const -16896
        i32.const 0
        local.get 1
        local.get 3
        call 17
        i32.const 0
        i32.ge_s
        select
        local.set 5
      end
      block  ;; label = @2
        local.get 5
        br_if 0 (;@2;)
        local.get 4
        call 31
        br_if 0 (;@2;)
        local.get 4
        i32.const 8
        i32.add
        local.set 7
        local.get 4
        i32.const 32
        i32.add
        local.set 5
        local.get 4
        i32.const 20
        i32.add
        local.set 10
        global.get 0
        i32.const 32
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        i32.const 16
        i32.add
        local.tee 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 3
        i32.const 1
        i32.store
        local.get 3
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 44
              i32.add
              local.tee 8
              i32.const 0
              i32.ne
              local.get 4
              i32.const 56
              i32.add
              local.tee 9
              i32.const 0
              i32.ne
              i32.and
              local.tee 13
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 16
              i32.add
              local.get 8
              local.get 9
              call 23
              local.tee 1
              br_if 1 (;@4;)
              i32.const -16896
              local.set 11
              local.get 7
              i32.const 1
              call 18
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 3
              i32.const 16
              i32.add
              local.get 7
              call 17
              br_if 2 (;@3;)
            end
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.eqz
              br_if 0 (;@5;)
              i32.const -16896
              local.set 11
              local.get 5
              i32.const 1
              call 18
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 10
              i32.const 1
              call 18
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 5
              local.get 7
              call 17
              i32.const 0
              i32.ge_s
              br_if 2 (;@3;)
              local.get 10
              local.get 7
              call 17
              i32.const 0
              i32.ge_s
              br_if 2 (;@3;)
            end
            i32.const 0
            local.set 11
            local.get 13
            local.get 5
            i32.const 0
            i32.ne
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 10
            i32.eqz
            br_if 1 (;@3;)
            i32.const -16896
            local.set 11
            local.get 8
            i32.const 1
            call 18
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 9
            i32.const 1
            call 18
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 3
            i32.const 16
            i32.add
            local.get 5
            local.get 10
            call 23
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            call 22
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            local.get 8
            call 22
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            local.get 3
            call 24
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.add
            i32.const 0
            call 18
            br_if 1 (;@3;)
            local.get 3
            i32.const 16
            i32.add
            local.get 5
            local.get 10
            call 23
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            call 22
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            local.get 9
            call 22
            local.tee 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            local.get 3
            call 24
            local.tee 1
            br_if 0 (;@4;)
            i32.const -16896
            i32.const 0
            local.get 3
            i32.const 16
            i32.add
            i32.const 0
            call 18
            select
            local.set 11
            br 1 (;@3;)
          end
          i32.const -16896
          local.get 1
          i32.const 16896
          i32.sub
          local.get 1
          i32.const -16896
          i32.eq
          select
          local.set 11
        end
        local.get 3
        i32.const 16
        i32.add
        call 2
        local.get 3
        call 2
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        local.get 11
        br_if 0 (;@2;)
        local.get 4
        i32.const 80
        i32.add
        local.set 3
        local.get 4
        i32.const 92
        i32.add
        local.set 7
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 16
        i32.add
        local.tee 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 1
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 68
            i32.add
            local.tee 10
            if  ;; label = @5
              local.get 8
              i32.eqz
              if  ;; label = @6
                i32.const -16512
                local.set 1
                br 3 (;@3;)
              end
              local.get 2
              i32.const 16
              i32.add
              local.get 8
              call 22
              local.tee 1
              br_if 1 (;@4;)
              local.get 2
              local.get 10
              local.get 5
              call 21
              local.tee 1
              br_if 1 (;@4;)
              local.get 2
              local.get 2
              local.get 2
              i32.const 16
              i32.add
              call 24
              local.tee 1
              br_if 1 (;@4;)
              i32.const -16896
              local.set 1
              local.get 2
              i32.const 0
              call 18
              br_if 2 (;@3;)
            end
            local.get 3
            if  ;; label = @5
              local.get 9
              i32.eqz
              if  ;; label = @6
                i32.const -16512
                local.set 1
                br 3 (;@3;)
              end
              local.get 2
              i32.const 16
              i32.add
              local.get 9
              call 22
              local.tee 1
              br_if 1 (;@4;)
              local.get 2
              local.get 3
              local.get 5
              call 21
              local.tee 1
              br_if 1 (;@4;)
              local.get 2
              local.get 2
              local.get 2
              i32.const 16
              i32.add
              call 24
              local.tee 1
              br_if 1 (;@4;)
              i32.const -16896
              local.set 1
              local.get 2
              i32.const 0
              call 18
              br_if 2 (;@3;)
            end
            local.get 7
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              br 2 (;@3;)
            end
            i32.const -16512
            local.set 1
            local.get 8
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.const 16
            i32.add
            local.get 7
            local.get 9
            call 23
            local.tee 1
            br_if 0 (;@4;)
            local.get 2
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            call 22
            local.tee 1
            br_if 0 (;@4;)
            local.get 2
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            local.get 8
            call 24
            local.tee 1
            br_if 0 (;@4;)
            i32.const -16896
            i32.const 0
            local.get 2
            i32.const 16
            i32.add
            i32.const 0
            call 18
            select
            local.set 1
            br 1 (;@3;)
          end
          local.get 1
          i32.const -16896
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const -16512
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 16896
          i32.sub
          local.set 1
        end
        local.get 2
        i32.const 16
        i32.add
        call 2
        local.get 2
        call 2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        i32.const -16896
        i32.const 0
        local.get 1
        select
        local.set 2
      end
      local.get 2
      local.set 1
    end
    local.get 6
    i32.const 32
    i32.add
    call 2
    local.get 6
    i32.const 16
    i32.add
    call 2
    local.get 6
    call 2
    local.get 1
    if  ;; label = @1
      local.get 4
      call 32
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          i32.const 768
          i32.const 0
          i32.store8
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          i32.const -16512
          local.set 1
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 4
            i32.const 8
            i32.add
            local.tee 3
            call 7
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=4
            i32.const 1024
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            i32.const 0
            call 18
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            i32.const 5
            i32.shl
            if (result i32)  ;; label = @5
              local.get 3
              i32.load offset=8
              i32.load
              i32.const 1
              i32.and
            else
              i32.const 0
            end
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 20
            i32.add
            local.tee 6
            i32.const 0
            call 18
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 1
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.load offset=4
                  call 13
                  local.tee 1
                  br_if 0 (;@7;)
                  i32.const -4
                  local.set 1
                  local.get 2
                  local.get 3
                  call 17
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=4
                  local.set 5
                  local.get 2
                  local.get 2
                  local.get 6
                  local.get 3
                  local.get 4
                  i32.const 104
                  i32.add
                  call 25
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                call 2
                br 1 (;@5;)
              end
              local.get 2
              local.get 5
              call 14
              local.set 1
              local.get 2
              call 2
              local.get 1
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 17024
            i32.sub
            local.set 1
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 12
        local.get 0
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          i32.const 768
          i32.const 0
          i32.store8
          global.get 0
          i32.const 160
          i32.sub
          local.tee 2
          global.set 0
          i32.const -16512
          local.set 1
          local.get 4
          call 31
          if (result i32)  ;; label = @4
            local.get 1
          else
            local.get 2
            i32.const 144
            i32.add
            local.tee 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i32.const 1
            i32.store
            local.get 1
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 128
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 112
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 96
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 48
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 32
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 80
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const -64
            i32.sub
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 16
            i32.add
            local.tee 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.const 1
            i32.store
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 1
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=4
            block  ;; label = @5
              local.get 1
              local.get 4
              i32.load offset=4
              call 13
              local.tee 1
              br_if 0 (;@5;)
              i32.const -4
              local.set 1
              local.get 2
              i32.const 144
              i32.add
              local.get 4
              i32.const 8
              i32.add
              local.tee 9
              call 17
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 16
              i32.add
              local.get 2
              i32.const 144
              i32.add
              call 4
              local.tee 1
              br_if 0 (;@5;)
              i32.const 0
              local.set 7
              global.get 0
              i32.const 16
              i32.sub
              local.tee 6
              global.set 0
              local.get 4
              i32.const 152
              i32.add
              local.set 5
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 6
              i32.const 1
              i32.store
              local.get 6
              i32.const 0
              i32.store offset=4
              block  ;; label = @6
                local.get 4
                i32.const 160
                i32.add
                i32.load
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 8
                  local.get 4
                  i32.const 140
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    local.get 7
                    i32.const 11
                    i32.eq
                    if  ;; label = @9
                      i32.const -17536
                      local.set 1
                      br 3 (;@6;)
                    end
                    local.get 5
                    local.get 4
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    call 28
                    local.tee 1
                    br_if 2 (;@6;)
                    local.get 6
                    local.get 4
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    call 28
                    local.tee 1
                    br_if 2 (;@6;)
                    local.get 3
                    local.get 5
                    local.get 6
                    call 23
                    local.tee 1
                    br_if 2 (;@6;)
                    local.get 3
                    local.get 3
                    local.get 8
                    call 24
                    local.tee 1
                    br_if 2 (;@6;)
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 3
                    local.get 3
                    local.get 8
                    call 29
                    local.tee 1
                    i32.const -14
                    i32.eq
                    br_if 0 (;@8;)
                  end
                  local.get 1
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 3
                  local.get 6
                  call 23
                  local.tee 1
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 3
                  local.get 8
                  call 24
                  local.tee 1
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 3
                  local.get 4
                  i32.const 20
                  i32.add
                  local.get 8
                  local.get 4
                  i32.const 104
                  i32.add
                  call 25
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 140
                i32.add
                local.tee 3
                local.get 3
                local.get 3
                call 23
                local.tee 1
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                local.get 4
                i32.const 8
                i32.add
                local.tee 3
                call 24
                local.tee 1
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                local.get 5
                call 23
                local.tee 1
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                local.get 3
                call 24
                local.set 1
              end
              local.get 6
              call 2
              local.get 6
              i32.const 16
              i32.add
              global.set 0
              local.get 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.tee 1
              local.get 1
              local.get 4
              i32.const 140
              i32.add
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              call 24
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 128
              i32.add
              local.get 4
              i32.const 44
              i32.add
              local.tee 3
              call 22
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 112
              i32.add
              local.get 4
              i32.const 56
              i32.add
              local.tee 6
              call 22
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 96
              i32.add
              i32.const 28
              call 28
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 48
              i32.add
              local.get 2
              i32.const 128
              i32.add
              local.get 2
              i32.const 96
              i32.add
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 48
              i32.add
              local.tee 1
              local.get 1
              local.get 4
              i32.const 68
              i32.add
              call 9
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 96
              i32.add
              i32.const 28
              call 28
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 32
              i32.add
              local.get 2
              i32.const 112
              i32.add
              local.get 2
              i32.const 96
              i32.add
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 32
              i32.add
              local.tee 1
              local.get 1
              local.get 4
              i32.const 80
              i32.add
              call 9
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 80
              i32.add
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const 48
              i32.add
              local.get 3
              local.get 4
              i32.const 116
              i32.add
              call 25
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const 32
              i32.add
              local.get 6
              local.get 4
              i32.const 128
              i32.add
              call 25
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const 80
              i32.add
              local.get 2
              i32.const -64
              i32.sub
              call 21
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 80
              i32.add
              local.get 2
              i32.const 144
              i32.add
              local.get 4
              i32.const 92
              i32.add
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const 80
              i32.add
              local.get 3
              call 24
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 80
              i32.add
              local.get 2
              i32.const 144
              i32.add
              local.get 6
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const -64
              i32.sub
              local.get 2
              i32.const 80
              i32.add
              call 9
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.tee 1
              local.get 1
              local.get 4
              i32.const 152
              i32.add
              call 23
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              call 24
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.const 144
              i32.add
              local.get 4
              i32.const 20
              i32.add
              local.get 9
              local.get 4
              i32.const 104
              i32.add
              call 25
              local.tee 1
              br_if 0 (;@5;)
              i32.const -17280
              local.set 1
              local.get 2
              local.get 2
              i32.const 16
              i32.add
              call 17
              br_if 0 (;@5;)
              local.get 2
              i32.const 144
              i32.add
              local.get 4
              i32.load offset=4
              call 14
              local.set 1
            end
            local.get 2
            i32.const 128
            i32.add
            call 2
            local.get 2
            i32.const 112
            i32.add
            call 2
            local.get 2
            i32.const 96
            i32.add
            call 2
            local.get 2
            i32.const 48
            i32.add
            call 2
            local.get 2
            i32.const 32
            i32.add
            call 2
            local.get 2
            i32.const 144
            i32.add
            call 2
            local.get 2
            i32.const 80
            i32.add
            call 2
            local.get 2
            i32.const -64
            i32.sub
            call 2
            local.get 2
            call 2
            local.get 2
            i32.const 16
            i32.add
            call 2
            local.get 1
            i32.const 17152
            i32.sub
            local.get 1
            local.get 1
            i32.const -128
            i32.gt_s
            select
            local.get 1
            local.get 1
            select
          end
          local.set 1
          local.get 2
          i32.const 160
          i32.add
          global.set 0
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call 32
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0
    i32.const 0
    return)
  (func (;1;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 2
    if  ;; label = @1
      i32.const 752
      i32.load
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 214013
        i32.mul
        i32.const 2531011
        i32.add
        local.tee 3
        i32.const 16
        i32.shr_u
        i32.const 32767
        i32.and
        i32.store offset=12
        local.get 1
        local.get 0
        i32.const 12
        i32.add
        i32.const 4
        local.get 2
        local.get 2
        i32.const 4
        i32.ge_u
        select
        local.tee 4
        call 33
        local.get 4
        i32.add
        local.set 1
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
      i32.const 752
      local.get 3
      i32.store
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 0
    return)
  (func (;2;) (type 4) (param i32)
    (local i32 i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.const 0
          local.get 2
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 0
        i32.load offset=8
        call 37
      end
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=4
      i32.const 0
    else
      local.get 1
    end
    drop)
  (func (;3;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const -16
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 10000
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.gt_u
      if  ;; label = @2
        local.get 1
        call 38
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          call 33
          drop
          local.get 3
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 3
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
      end
      i32.const 0
      local.set 2
    end
    local.get 2
    return)
  (func (;4;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.tee 3
              i32.const 1
              i32.sub
              local.tee 2
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 0
            local.get 1
            i32.load
            i32.store
            local.get 0
            i32.load offset=4
            local.tee 4
            local.get 3
            i32.ge_u
            br_if 1 (;@3;)
            i32.const -16
            local.set 2
            local.get 3
            i32.const 10000
            i32.gt_u
            br_if 3 (;@1;)
            local.get 3
            call 38
            local.tee 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=8
            local.tee 2
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 4
              i32.const 2
              i32.shl
              local.tee 4
              call 33
              drop
              local.get 4
              if  ;; label = @6
                local.get 2
                i32.const 0
                local.get 4
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 0
              i32.load offset=8
              call 37
            end
            local.get 0
            local.get 5
            i32.store offset=8
            local.get 0
            local.get 3
            i32.store offset=4
            br 2 (;@2;)
          end
          i32.const 0
          local.set 2
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          i32.load offset=8
          i32.const 0
          local.get 1
          i32.const 2
          i32.shl
          call 35
          drop
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=8
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        local.get 4
        local.get 3
        i32.sub
        i32.const 2
        i32.shl
        call 35
        drop
        local.get 0
        i32.load offset=8
        local.set 5
      end
      local.get 5
      local.get 1
      i32.load offset=8
      local.get 3
      i32.const 2
      i32.shl
      call 33
      drop
      i32.const 0
      local.set 2
    end
    local.get 2
    return)
  (func (;5;) (type 1) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        local.set 3
        local.get 0
        i32.load offset=8
        local.set 2
        br 1 (;@1;)
      end
      i32.const 1
      call 38
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const -16
        return
      end
      local.get 0
      i32.load offset=8
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        call 37
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      i32.const 1
      i32.store offset=4
      i32.const 4
      local.set 3
    end
    local.get 2
    i32.const 0
    local.get 3
    call 35
    drop
    local.get 0
    i32.load offset=8
    local.get 1
    local.get 1
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.add
    local.get 2
    i32.xor
    i32.store
    local.get 0
    local.get 2
    i32.const 1
    i32.or
    i32.store
    i32.const 0
    return)
  (func (;6;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    local.set 0
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 2
          i32.const 32
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 5
      i32.shl
      i32.const 32
      i32.add
    end
    local.set 4
    i32.const 0
    local.set 1
    local.get 2
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      i32.const -2147483648
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.tee 0
        i32.const 30
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.shr_u
          local.tee 3
          local.get 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      local.get 0
      i32.const -1
      i32.xor
    else
      i32.const 0
    end
    local.get 4
    i32.add
    return)
  (func (;7;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    local.set 0
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 2
          i32.const 39
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 5
      i32.shl
      i32.const 39
      i32.add
    end
    local.set 4
    i32.const 0
    local.set 1
    local.get 2
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      i32.const -2147483648
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.tee 0
        i32.const 30
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.shr_u
          local.tee 3
          local.get 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      local.get 0
      i32.const -1
      i32.xor
    else
      i32.const 0
    end
    local.get 4
    i32.add
    i32.const 3
    i32.shr_u
    return)
  (func (;8;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.tee 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=8
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 2
        br_if 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 3
          local.get 1
          i32.const 2
          i32.shl
          br 1 (;@2;)
        end
        i32.const 1
        call 38
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const -16
          return
        end
        local.get 0
        i32.load offset=8
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store offset=4
        i32.const 4
      end
      local.set 1
      local.get 3
      i32.const 0
      local.get 1
      call 35
      drop
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.store
      local.get 0
      i32.const 1
      i32.store
      i32.const 0
      return
    end
    i32.const -16
    local.set 3
    block  ;; label = @1
      local.get 6
      i32.const 1
      i32.add
      local.tee 5
      i32.const 10000
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.gt_u
      if  ;; label = @2
        local.get 5
        call 38
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 7
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 4
          call 33
          drop
          local.get 4
          if  ;; label = @4
            local.get 3
            i32.const 0
            local.get 4
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 7
        i32.store offset=8
        local.get 0
        local.get 5
        i32.store offset=4
      end
      local.get 0
      local.get 1
      call 4
      local.tee 3
      br_if 0 (;@1;)
      local.get 6
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=8
      local.get 2
      i32.const 1
      i32.sub
      call 10
      i32.const 0
      local.set 3
    end
    local.get 3
    return)
  (func (;9;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 6
          local.get 2
          i32.load
          i32.mul
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.tee 3
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.get 3
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 2
            i32.load offset=4
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.tee 5
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=8
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 3
            local.get 5
            i32.gt_u
            br_if 1 (;@3;)
            local.get 3
            local.get 5
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.eqz
                br_if 3 (;@3;)
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 2
                i32.shl
                local.tee 4
                local.get 1
                i32.load offset=8
                i32.add
                i32.load
                local.tee 5
                local.get 2
                i32.load offset=8
                local.get 4
                i32.add
                i32.load
                local.tee 4
                i32.gt_u
                br_if 3 (;@3;)
                local.get 4
                local.get 5
                i32.le_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 2
            local.get 1
            call 20
            local.tee 3
            br_if 3 (;@1;)
            i32.const 0
            local.get 6
            i32.sub
            local.set 6
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          local.get 2
          call 19
          local.tee 3
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 2
        call 20
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 6
      i32.store
      i32.const 0
      local.set 3
    end
    local.get 3
    return)
  (func (;10;) (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 3
    local.set 9
    i32.const 0
    local.set 3
    local.get 0
    i32.const 15
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        local.get 3
        i32.add
        local.tee 7
        local.get 2
        i32.load
        i32.add
        local.tee 8
        i32.store
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.gt_u
        i32.add
        local.get 7
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=4
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=4
        i32.add
        local.tee 8
        i32.store offset=4
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=8
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=8
        i32.add
        local.tee 8
        i32.store offset=8
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=12
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=12
        i32.add
        local.tee 8
        i32.store offset=12
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=16
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=16
        i32.add
        local.tee 8
        i32.store offset=16
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=20
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=20
        i32.add
        local.tee 8
        i32.store offset=20
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=24
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=24
        i32.add
        local.tee 8
        i32.store offset=24
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=28
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=28
        i32.add
        local.tee 8
        i32.store offset=28
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=32
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=32
        i32.add
        local.tee 8
        i32.store offset=32
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=36
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=36
        i32.add
        local.tee 8
        i32.store offset=36
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=40
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=40
        i32.add
        local.tee 8
        i32.store offset=40
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=44
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=44
        i32.add
        local.tee 8
        i32.store offset=44
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=48
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=48
        i32.add
        local.tee 8
        i32.store offset=48
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=52
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=52
        i32.add
        local.tee 8
        i32.store offset=52
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=56
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=56
        i32.add
        local.tee 8
        i32.store offset=56
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=60
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=60
        i32.add
        local.tee 8
        i32.store offset=60
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.set 3
        local.get 2
        i32.const -64
        i32.sub
        local.set 2
        local.get 1
        i32.const -64
        i32.sub
        local.set 1
        local.get 0
        i32.const 16
        i32.sub
        local.tee 0
        i32.const 15
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 7
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        local.get 3
        i32.add
        local.tee 7
        local.get 2
        i32.load
        i32.add
        local.tee 8
        i32.store
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.gt_u
        i32.add
        local.get 7
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=4
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=4
        i32.add
        local.tee 8
        i32.store offset=4
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=8
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=8
        i32.add
        local.tee 8
        i32.store offset=8
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=12
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=12
        i32.add
        local.tee 8
        i32.store offset=12
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=16
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=16
        i32.add
        local.tee 8
        i32.store offset=16
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=20
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=20
        i32.add
        local.tee 8
        i32.store offset=20
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=24
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=24
        i32.add
        local.tee 8
        i32.store offset=24
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 2
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=28
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=28
        i32.add
        local.tee 8
        i32.store offset=28
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 5
        local.get 3
        local.get 7
        i32.lt_u
        i32.add
        local.get 3
        local.get 8
        i32.gt_u
        i32.add
        local.set 3
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        local.get 1
        i32.const 32
        i32.add
        local.set 1
        local.get 0
        i32.const 8
        i32.sub
        local.tee 0
        i32.const 7
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        local.get 3
        i32.add
        local.tee 7
        local.get 2
        i32.load
        i32.add
        local.tee 8
        i32.store
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 5
        local.get 3
        local.get 7
        i32.gt_u
        i32.add
        local.get 7
        local.get 8
        i32.gt_u
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 0
        i32.const 1
        i32.sub
      else
        local.get 0
      end
      local.set 7
      local.get 0
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        local.get 3
        i32.add
        local.tee 0
        local.get 2
        i32.load
        i32.add
        local.tee 8
        i32.store
        global.get 6
        local.set 6
        local.get 4
        local.set 5
        i32.const 0
        local.set 4
        local.get 6
        local.set 5
        local.get 2
        local.get 5
        local.get 0
        local.get 3
        i32.lt_u
        i32.add
        local.get 0
        local.get 8
        i32.gt_u
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=4
        i32.const 0
        local.get 9
        i32.const 0
        call 47
        local.tee 4
        i32.add
        local.tee 0
        local.get 2
        i32.load offset=4
        i32.add
        local.tee 8
        i32.store offset=4
        global.get 6
        local.set 5
        local.get 4
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 5
        local.get 0
        local.get 3
        i32.lt_u
        i32.add
        local.get 0
        local.get 8
        i32.gt_u
        i32.add
        local.set 3
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 7
        i32.const 2
        i32.sub
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      local.tee 0
      local.get 3
      i32.add
      local.tee 1
      i32.store
      local.get 0
      local.get 1
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load offset=4
        local.tee 0
        i32.const 1
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 0
        local.get 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end)
  (func (;11;) (type 1) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store offset=20
    local.get 2
    i32.const 1
    i32.store offset=16
    local.get 2
    i32.const 1
    i32.store offset=12
    local.get 2
    local.get 2
    i32.const 12
    i32.add
    i32.store offset=24
    local.get 0
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    call 9
    local.set 0
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;12;) (type 3) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.load offset=4
    local.tee 8
    local.set 5
    block  ;; label = @1
      loop  ;; label = @2
        i32.const -12
        local.set 6
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=8
        local.tee 7
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 3
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=88
      local.get 4
      i32.const 1
      i32.store offset=80
      local.get 4
      i32.const 0
      i32.store offset=84
      local.get 4
      i32.const 0
      i32.store offset=72
      local.get 4
      i32.const 1
      i32.store offset=64
      local.get 4
      i32.const 0
      i32.store offset=68
      local.get 4
      i32.const 0
      i32.store offset=56
      local.get 4
      i32.const 1
      i32.store offset=48
      local.get 4
      i32.const 0
      i32.store offset=52
      local.get 4
      i32.const 0
      i32.store offset=40
      local.get 4
      i32.const 1
      i32.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      i32.const 1
      i32.store offset=16
      local.get 4
      i32.const 3
      i32.store offset=20
      local.get 4
      local.get 4
      i32.const 4
      i32.add
      i32.store offset=24
      local.get 2
      i32.load offset=4
      local.set 6
      loop  ;; label = @2
        local.get 6
        local.tee 5
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          local.get 5
          i32.const 1
          i32.sub
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 8
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 6
            i32.const 1
            i32.sub
            local.tee 8
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i32.ge_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.const 1
              i32.sub
              local.tee 5
              i32.const 2
              i32.shl
              local.tee 6
              local.get 2
              i32.load offset=8
              i32.add
              i32.load
              local.tee 8
              local.get 6
              local.get 7
              i32.add
              i32.load
              local.tee 6
              i32.gt_u
              br_if 2 (;@3;)
              local.get 6
              local.get 8
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 3
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                local.set 5
                local.get 3
                i32.const 2
                i32.shl
                br 1 (;@5;)
              end
              i32.const 1
              call 38
              local.tee 5
              i32.eqz
              if  ;; label = @6
                i32.const -16
                local.set 5
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=8
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                call 37
              end
              local.get 0
              local.get 5
              i32.store offset=8
              local.get 0
              i32.const 1
              i32.store offset=4
              i32.const 4
            end
            local.set 3
            local.get 5
            i32.const 0
            local.get 3
            call 35
            drop
            local.get 0
            i32.load offset=8
            i32.const 0
            i32.store
            local.get 0
            i32.const 1
            i32.store
          end
          i32.const 0
          local.set 6
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          call 4
          local.tee 5
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 80
        i32.add
        local.get 2
        call 4
        local.tee 5
        br_if 0 (;@2;)
        local.get 4
        i32.const -64
        i32.sub
        local.get 3
        call 4
        local.tee 5
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.store offset=80
        local.get 4
        i32.const 1
        i32.store offset=64
        i32.const -16
        local.set 5
        local.get 2
        i32.load offset=4
        i32.const 2
        i32.add
        local.tee 8
        i32.const 10000
        i32.gt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 8
          if  ;; label = @4
            local.get 8
            call 38
            local.tee 6
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            i32.store offset=56
            local.get 4
            local.get 8
            i32.store offset=52
            local.get 8
            i32.const 2
            i32.shl
            local.set 7
            br 1 (;@3;)
          end
          i32.const 4
          local.set 7
          i32.const 1
          call 38
          local.tee 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          local.get 6
          i32.store offset=56
          local.get 4
          i32.const 1
          i32.store offset=52
        end
        i32.const 0
        local.set 8
        local.get 6
        i32.const 0
        local.get 7
        call 35
        drop
        local.get 4
        i32.load offset=56
        local.tee 12
        i32.const 0
        i32.store
        local.get 4
        i32.const 1
        i32.store offset=48
        local.get 4
        i32.const 32
        i32.add
        local.get 2
        i32.load offset=4
        i32.const 2
        i32.add
        call 3
        local.tee 5
        br_if 0 (;@2;)
        local.get 4
        i32.const -64
        i32.sub
        call 6
        i32.const 31
        i32.and
        local.tee 5
        i32.const 31
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 80
          i32.add
          local.get 5
          i32.const 31
          i32.xor
          local.tee 8
          call 15
          local.tee 5
          br_if 1 (;@2;)
          local.get 4
          i32.const -64
          i32.sub
          local.get 8
          call 15
          local.tee 5
          br_if 1 (;@2;)
        end
        local.get 4
        i32.const -64
        i32.sub
        local.get 4
        i32.load offset=84
        i32.const 1
        i32.sub
        local.tee 6
        local.get 4
        i32.load offset=68
        local.tee 13
        i32.const 1
        i32.sub
        local.tee 11
        i32.sub
        local.tee 7
        i32.const 5
        i32.shl
        local.tee 9
        call 15
        local.tee 5
        br_if 0 (;@2;)
        local.get 12
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 4
          i32.const 80
          i32.add
          local.get 4
          i32.const -64
          i32.sub
          call 17
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 7
            local.get 7
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get 4
            i32.const 80
            i32.add
            local.tee 5
            local.get 5
            local.get 4
            i32.const -64
            i32.sub
            call 21
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 4
        i32.const -64
        i32.sub
        local.get 9
        call 16
        local.tee 5
        br_if 0 (;@2;)
        local.get 6
        local.get 11
        i32.gt_u
        if  ;; label = @3
          local.get 13
          i32.const 2
          i32.sub
          i32.const 2
          i32.shl
          local.set 14
          loop  ;; label = @4
            i32.const -1
            local.set 5
            local.get 4
            i32.load offset=88
            local.tee 15
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.tee 9
            i32.load
            local.tee 7
            local.get 11
            i32.const 2
            i32.shl
            local.tee 16
            local.get 4
            i32.load offset=72
            i32.add
            i32.load
            local.tee 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 9
              i32.const 4
              i32.sub
              i32.load
              local.get 7
              local.set 5
              i32.const 0
              i32.or
              local.get 7
              local.get 10
              i32.const 0
              call 48
              local.tee 7
              local.set 10
              global.get 6
              local.set 5
              local.get 5
              i32.eqz
              local.get 7
              i32.const -1
              i32.eq
              i32.and
              local.get 5
              i32.const 0
              i32.ne
              i32.or
              local.set 7
              i32.const -1
              local.get 10
              local.get 7
              select
              local.set 10
              local.get 10
            else
              local.get 5
            end
            local.set 5
            local.get 12
            local.get 6
            local.get 13
            i32.sub
            local.tee 10
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            local.get 5
            i32.store
            local.get 4
            local.get 6
            i32.const 2
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 9
              i32.const 8
              i32.sub
              i32.load
            else
              i32.const 0
            end
            i32.store offset=4
            local.get 4
            local.get 15
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store offset=8
            local.get 4
            local.get 9
            i32.load
            i32.store offset=12
            local.get 7
            local.get 7
            i32.load
            i32.const 1
            i32.add
            local.tee 5
            i32.store
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 1
              i32.sub
              i32.store
              local.get 4
              i32.const 32
              i32.add
              i32.const 0
              call 5
              local.tee 5
              br_if 3 (;@2;)
              local.get 4
              i32.load offset=72
              local.set 5
              local.get 4
              i32.load offset=40
              local.tee 9
              local.get 11
              if (result i32)  ;; label = @6
                local.get 5
                local.get 14
                i32.add
                i32.load
              else
                i32.const 0
              end
              i32.store
              local.get 9
              local.get 5
              local.get 16
              i32.add
              i32.load
              i32.store offset=4
              local.get 4
              i32.const 32
              i32.add
              local.tee 5
              local.get 5
              local.get 7
              i32.load
              call 8
              local.tee 5
              br_if 3 (;@2;)
              local.get 7
              i32.load
              local.set 5
              local.get 4
              i32.const 32
              i32.add
              local.get 4
              i32.const 16
              i32.add
              call 17
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 4
            i32.const 32
            i32.add
            local.get 4
            i32.const -64
            i32.sub
            local.get 5
            call 8
            local.tee 5
            br_if 2 (;@2;)
            local.get 4
            i32.const 32
            i32.add
            local.get 10
            i32.const 5
            i32.shl
            local.tee 9
            call 15
            local.tee 5
            br_if 2 (;@2;)
            local.get 4
            i32.const 80
            i32.add
            local.tee 5
            local.get 5
            local.get 4
            i32.const 32
            i32.add
            call 21
            local.tee 5
            br_if 2 (;@2;)
            local.get 4
            i32.const 80
            i32.add
            i32.const 0
            call 18
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.const 32
              i32.add
              local.get 4
              i32.const -64
              i32.sub
              call 4
              local.tee 5
              br_if 3 (;@2;)
              local.get 4
              i32.const 32
              i32.add
              local.get 9
              call 15
              local.tee 5
              br_if 3 (;@2;)
              local.get 4
              i32.const 80
              i32.add
              local.tee 5
              local.get 5
              local.get 4
              i32.const 32
              i32.add
              call 9
              local.tee 5
              br_if 3 (;@2;)
              local.get 7
              local.get 7
              i32.load
              i32.const 1
              i32.sub
              i32.store
            end
            local.get 6
            local.get 11
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 48
          i32.add
          call 4
          local.tee 5
          br_if 1 (;@2;)
          local.get 0
          local.get 3
          i32.load
          local.get 2
          i32.load
          i32.mul
          i32.store
        end
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.const 80
        i32.add
        local.get 8
        call 16
        local.tee 5
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load
        i32.store offset=80
        local.get 1
        local.get 4
        i32.const 80
        i32.add
        call 4
        local.tee 5
        br_if 0 (;@2;)
        i32.const 0
        local.set 5
        local.get 1
        i32.const 0
        call 18
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store
      end
      local.get 4
      i32.load offset=88
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=84
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 4
        i32.load offset=88
        call 37
      end
      local.get 4
      i32.const 0
      i32.store offset=88
      local.get 4
      i32.const 1
      i32.store offset=80
      local.get 4
      i32.const 0
      i32.store offset=84
      local.get 4
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=68
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 4
        i32.load offset=72
        call 37
      end
      local.get 4
      i32.const 0
      i32.store offset=72
      local.get 4
      i32.const 1
      i32.store offset=64
      local.get 4
      i32.const 0
      i32.store offset=68
      local.get 4
      i32.load offset=56
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=52
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 4
        i32.load offset=56
        call 37
      end
      local.get 4
      i32.const 0
      i32.store offset=56
      local.get 4
      i32.const 1
      i32.store offset=48
      local.get 4
      i32.const 0
      i32.store offset=52
      local.get 4
      i32.load offset=40
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=36
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 4
        i32.load offset=40
        call 37
      end
      local.get 4
      i32.const 0
      i32.store offset=40
      local.get 4
      i32.const 1
      i32.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      i32.const 4
      i32.add
      i32.const 0
      i32.const 12
      i32.const 64
      i32.load
      call_indirect (type 0)
      drop
      local.get 5
      local.set 6
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0
    local.get 6
    return)
  (func (;13;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.shr_u
        local.get 1
        i32.const 3
        i32.and
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 4
              i32.const 64
              i32.load
              call_indirect (type 0)
              drop
            end
            local.get 0
            i32.load offset=8
            call 37
          end
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          i32.const 0
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.const 0
          local.get 3
          i32.const 2
          i32.shl
          call 35
          drop
          local.get 0
          i32.const 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 4
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 4
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        i32.const 0
        i32.store offset=4
        i32.const -16
        local.set 4
        local.get 3
        i32.const 10000
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        call 38
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=4
      end
      i32.const 0
      local.set 4
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 3
      i32.const 2
      i32.shl
      local.tee 2
      local.get 1
      i32.sub
      i32.add
      i32.const 768
      local.get 1
      call 33
      drop
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.add
      i32.const 4
      i32.sub
      local.set 0
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        local.get 0
        i32.load
        local.tee 3
        i32.const 24
        i32.shl
        local.get 3
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.or
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 3
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 0
        local.get 2
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        local.get 2
        i32.const 24
        i32.shl
        i32.or
        local.get 2
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 2
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 0
        i32.const 4
        i32.sub
        local.tee 0
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 4
    return)
  (func (;14;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 768
    local.set 4
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 3
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=8
        local.set 5
        local.get 1
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const -4
            i32.and
            i32.add
            i32.load
            local.get 2
            i32.const 3
            i32.shl
            i32.shr_u
            i32.const 255
            i32.and
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.set 3
          br 2 (;@1;)
        end
        i32.const -8
        return
      end
      i32.const 768
      i32.const 0
      local.get 1
      local.get 3
      i32.sub
      local.tee 1
      call 35
      local.get 1
      i32.add
      local.set 4
    end
    local.get 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 0
    local.set 2
    local.get 3
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const -2
      i32.and
      local.set 1
      loop  ;; label = @2
        local.get 4
        local.get 3
        local.get 2
        i32.const -1
        i32.xor
        i32.add
        i32.add
        local.get 2
        i32.const -4
        i32.and
        local.tee 5
        local.get 0
        i32.load offset=8
        i32.add
        i32.load
        local.get 2
        i32.const 3
        i32.shl
        i32.const 16
        i32.and
        local.tee 6
        i32.shr_u
        i32.store8
        local.get 3
        local.get 2
        i32.sub
        local.get 4
        i32.add
        i32.const 2
        i32.sub
        local.get 0
        i32.load offset=8
        local.get 5
        i32.add
        i32.load
        local.get 6
        i32.const 8
        i32.or
        i32.shr_u
        i32.store8
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 1
        i32.const 2
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      local.get 3
      local.get 2
      i32.const -1
      i32.xor
      i32.add
      i32.add
      local.get 0
      i32.load offset=8
      local.get 2
      i32.const -4
      i32.and
      i32.add
      i32.load
      local.get 2
      i32.const 3
      i32.shl
      i32.shr_u
      i32.store8
    end
    i32.const 0
    return)
  (func (;15;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 5
          local.get 3
          local.set 2
          block (result i32)  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load
                local.set 7
                i32.const 32
                br 2 (;@4;)
              end
              local.get 5
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 2
            i32.const 5
            i32.shl
            i32.const 32
            i32.add
          end
          local.set 6
          i32.const 0
          local.set 2
          local.get 7
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const -2147483648
            local.set 4
            loop  ;; label = @5
              local.get 2
              local.tee 5
              i32.const 30
              i32.le_u
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 4
                i32.const 1
                i32.shr_u
                local.tee 4
                local.get 7
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 5
            i32.const -1
            i32.xor
          else
            i32.const 0
          end
          local.get 6
          i32.add
        else
          i32.const 0
        end
        local.get 1
        i32.add
        local.tee 2
        local.get 3
        i32.const 5
        i32.shl
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.set 2
          br 1 (;@2;)
        end
        i32.const -16
        local.set 7
        local.get 2
        i32.const 5
        i32.shr_u
        local.get 2
        i32.const 31
        i32.and
        i32.const 0
        i32.ne
        i32.add
        local.tee 2
        i32.const 10000
        i32.gt_u
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        call 38
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.tee 5
        if  ;; label = @3
          local.get 4
          local.get 5
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          call 33
          drop
          local.get 3
          if  ;; label = @4
            local.get 5
            i32.const 0
            local.get 3
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 0
        local.get 2
        i32.store offset=4
      end
      local.get 1
      i32.const 31
      i32.and
      local.set 5
      local.get 1
      i32.const 5
      i32.shr_u
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.const 32
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.le_u
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.const -1
          i32.xor
          local.tee 7
          i32.add
          local.set 9
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 2
          local.get 4
          i32.sub
          i32.const 3
          i32.and
          local.tee 6
          if  ;; label = @4
            local.get 2
            local.set 3
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 2
              i32.shl
              i32.add
              local.get 1
              local.get 3
              local.get 7
              i32.add
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.store
              local.get 2
              local.set 3
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              br_if 0 (;@5;)
            end
          end
          local.get 9
          i32.const 2
          i32.le_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 2
            local.get 7
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 1
            local.get 2
            i32.const 2
            i32.sub
            local.tee 6
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 3
            local.get 7
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 1
            local.get 2
            i32.const 3
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 6
            local.get 7
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 1
            local.get 2
            i32.const 4
            i32.sub
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 3
            local.get 7
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 4
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.const 0
        local.get 2
        i32.const 2
        i32.shl
        call 35
        drop
      end
      i32.const 0
      local.set 7
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 4
      i32.le_u
      br_if 0 (;@1;)
      i32.const 32
      local.get 5
      i32.sub
      local.set 2
      local.get 1
      local.get 4
      i32.sub
      local.tee 6
      i32.const 3
      i32.and
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 9
      block  ;; label = @2
        local.get 1
        local.get 4
        i32.const -1
        i32.xor
        i32.add
        i32.const 3
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 6
        i32.const -4
        i32.and
        local.set 0
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 9
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.load
          local.set 8
          local.get 6
          local.get 1
          local.get 8
          local.get 5
          i32.shl
          i32.or
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.tee 1
          local.get 1
          i32.load
          local.tee 1
          local.get 5
          i32.shl
          local.get 8
          local.get 2
          i32.shr_u
          i32.or
          i32.store
          local.get 6
          i32.const 8
          i32.add
          local.tee 8
          local.get 8
          i32.load
          local.tee 8
          local.get 5
          i32.shl
          local.get 1
          local.get 2
          i32.shr_u
          i32.or
          i32.store
          local.get 6
          i32.const 12
          i32.add
          local.tee 1
          local.get 1
          i32.load
          local.tee 1
          local.get 5
          i32.shl
          local.get 8
          local.get 2
          i32.shr_u
          i32.or
          i32.store
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 1
          local.get 2
          i32.shr_u
          local.set 1
          local.get 0
          i32.const 4
          i32.sub
          local.tee 0
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 9
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        local.get 0
        i32.load
        local.tee 0
        local.get 5
        i32.shl
        local.get 1
        i32.or
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.shr_u
        local.set 1
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 7
    return)
  (func (;16;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 1
      i32.const 5
      i32.shr_u
      local.tee 2
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 31
        i32.and
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.ne
        br_if 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 3
          i32.const 2
          i32.shl
          br 1 (;@2;)
        end
        i32.const 1
        call 38
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const -16
          return
        end
        local.get 0
        i32.load offset=8
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store offset=4
        i32.const 4
      end
      local.set 3
      local.get 1
      i32.const 0
      local.get 3
      call 35
      drop
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.store
      local.get 0
      i32.const 1
      i32.store
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.sub
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 3
        i32.and
        local.set 7
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.set 1
        local.get 3
        local.get 2
        i32.const -1
        i32.xor
        i32.add
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const -4
          i32.and
          local.set 8
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 1
            local.get 2
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 4
            local.get 1
            i32.const 1
            i32.or
            local.tee 9
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 2
            local.get 9
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 4
            local.get 1
            i32.const 2
            i32.or
            local.tee 9
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 2
            local.get 9
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 4
            local.get 1
            i32.const 3
            i32.or
            local.tee 9
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 2
            local.get 9
            i32.add
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 8
            i32.const 4
            i32.sub
            local.tee 8
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          local.get 1
          local.get 2
          i32.add
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 5
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      local.get 2
      i32.const 2
      i32.shl
      call 35
      drop
    end
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 32
      local.get 6
      i32.sub
      local.set 1
      local.get 3
      i32.const 3
      i32.and
      local.set 7
      local.get 0
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        i32.const 3
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        i32.const -4
        i32.and
        local.set 8
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 3
          i32.const 2
          i32.shl
          local.get 4
          i32.add
          local.tee 2
          i32.const 4
          i32.sub
          local.tee 5
          local.get 0
          local.get 5
          i32.load
          local.tee 5
          local.get 6
          i32.shr_u
          i32.or
          i32.store
          local.get 2
          i32.const 8
          i32.sub
          local.tee 0
          local.get 5
          local.get 1
          i32.shl
          local.get 0
          i32.load
          local.tee 0
          local.get 6
          i32.shr_u
          i32.or
          i32.store
          local.get 0
          local.get 1
          i32.shl
          local.set 5
          local.get 2
          i32.const 12
          i32.sub
          local.tee 2
          i32.load
          local.set 0
          local.get 2
          local.get 0
          local.get 6
          i32.shr_u
          local.get 5
          i32.or
          i32.store
          local.get 0
          local.get 1
          i32.shl
          local.set 5
          local.get 4
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.set 0
          local.get 2
          local.get 0
          local.get 6
          i32.shr_u
          local.get 5
          i32.or
          i32.store
          local.get 0
          local.get 1
          i32.shl
          local.set 0
          local.get 8
          i32.const 4
          i32.sub
          local.tee 8
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 0
        local.get 2
        i32.load
        local.tee 2
        local.get 6
        i32.shr_u
        i32.or
        i32.store
        local.get 2
        local.get 1
        i32.shl
        local.set 0
        local.get 7
        i32.const 1
        i32.sub
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    return)
  (func (;17;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 1
    i32.load offset=4
    local.set 4
    block  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.get 2
          i32.const 1
          i32.sub
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 3
      br_if 0 (;@1;)
      i32.const 0
      return
    end
    local.get 2
    local.get 3
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.load
      return
    end
    local.get 2
    local.get 3
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      local.get 1
      i32.load
      i32.sub
      return
    end
    i32.const 1
    local.set 2
    local.get 1
    i32.load
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const -1
        local.set 2
        local.get 4
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.add
        i32.load
        local.tee 5
        local.get 1
        i32.load offset=8
        local.get 2
        i32.add
        i32.load
        local.tee 2
        i32.gt_u
        if  ;; label = @3
          local.get 4
          return
        end
        local.get 2
        local.get 5
        i32.le_u
        br_if 0 (;@2;)
      end
      i32.const 0
      local.get 4
      i32.sub
      local.set 2
    end
    local.get 2
    return)
  (func (;18;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    local.get 1
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.add
    local.get 2
    i32.xor
    local.set 3
    i32.const 1
    i32.const -1
    local.get 1
    i32.const 0
    i32.lt_s
    select
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load
      local.set 2
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        return
      end
      local.get 5
      i32.const 1
      i32.gt_u
      if  ;; label = @2
        local.get 2
        return
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            i32.const 1
            return
          end
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          i32.const -1
          local.get 2
          br_if 1 (;@2;)
          drop
        end
        local.get 3
        local.get 0
        i32.load offset=8
        i32.load
        local.tee 0
        i32.lt_u
        if  ;; label = @3
          local.get 2
          return
        end
        i32.const 0
        local.get 2
        i32.sub
        i32.const 0
        local.get 0
        local.get 3
        i32.lt_u
        select
      end
      return
    end
    local.get 4
    i32.const 0
    local.get 3
    select
    return)
  (func (;19;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 0
      local.get 1
      local.get 0
      local.get 2
      i32.eq
      local.tee 3
      select
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 4
        call 4
        local.tee 10
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store
      local.get 1
      local.get 2
      local.get 3
      select
      local.tee 5
      i32.load offset=4
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=8
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        i32.const -16
        local.set 10
        local.get 1
        i32.const 10000
        i32.gt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 8
          i32.gt_u
          if  ;; label = @4
            local.get 1
            call 38
            local.tee 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 4
              local.get 3
              local.get 8
              i32.const 2
              i32.shl
              local.tee 2
              call 33
              drop
              local.get 2
              if  ;; label = @6
                local.get 3
                i32.const 0
                local.get 2
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 0
              i32.load offset=8
              call 37
            end
            local.get 0
            local.get 4
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store offset=4
            local.get 1
            local.set 8
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.set 4
        end
        local.get 1
        i32.const 1
        i32.and
        local.set 11
        local.get 5
        i32.load offset=8
        local.set 9
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.const -2
          i32.and
          local.set 12
          local.get 4
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            local.tee 7
            local.get 6
            i32.add
            local.tee 6
            local.get 9
            i32.load
            i32.add
            local.tee 3
            i32.store
            local.get 2
            local.get 2
            i32.load offset=4
            local.tee 5
            local.get 3
            local.get 6
            i32.lt_u
            local.get 6
            local.get 7
            i32.lt_u
            i32.add
            i32.add
            local.tee 7
            local.get 9
            i32.load offset=4
            i32.add
            local.tee 3
            i32.store offset=4
            local.get 3
            local.get 7
            i32.lt_u
            local.get 5
            local.get 7
            i32.gt_u
            i32.add
            local.set 6
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 9
            i32.const 8
            i32.add
            local.set 9
            local.get 12
            i32.const 2
            i32.sub
            local.tee 12
            br_if 0 (;@4;)
          end
        end
        local.get 11
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          local.tee 5
          local.get 6
          i32.add
          local.tee 7
          local.get 9
          i32.load
          i32.add
          local.tee 3
          i32.store
          local.get 3
          local.get 7
          i32.lt_u
          local.get 5
          local.get 7
          i32.gt_u
          i32.add
          local.set 6
          local.get 2
          i32.const 4
          i32.add
        else
          local.get 2
        end
        local.set 2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 5
          local.get 1
          local.get 8
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 5
            i32.const 10000
            i32.gt_u
            br_if 3 (;@1;)
            local.get 5
            local.get 8
            i32.gt_u
            if (result i32)  ;; label = @5
              local.get 5
              call 38
              local.tee 4
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              if  ;; label = @6
                local.get 4
                local.get 3
                local.get 8
                i32.const 2
                i32.shl
                local.tee 2
                call 33
                drop
                local.get 2
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  local.get 2
                  i32.const 64
                  i32.load
                  call_indirect (type 0)
                  drop
                end
                local.get 0
                i32.load offset=8
                call 37
              end
              local.get 0
              local.get 4
              i32.store offset=8
              local.get 0
              local.get 5
              i32.store offset=4
              local.get 5
            else
              local.get 8
            end
            local.set 8
            local.get 4
            local.set 3
            local.get 4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
          else
            local.get 2
          end
          local.tee 2
          local.get 2
          i32.load
          local.tee 11
          local.get 6
          i32.add
          local.tee 7
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          i32.const 1
          local.set 6
          local.get 5
          local.set 1
          local.get 7
          local.get 11
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 10
    end
    local.get 10
    return)
  (func (;20;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load offset=4
    local.set 3
    block  ;; label = @1
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.set 6
            i32.const 0
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=8
          local.get 4
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        i32.const -10
        local.set 3
        local.get 4
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.gt_u
        br_if 1 (;@1;)
        local.get 4
        local.set 3
        local.get 1
        i32.const 4
        i32.add
      end
      local.set 8
      local.get 3
      local.set 7
      i32.const -16
      local.set 3
      local.get 6
      i32.const 10000
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 6
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 6
      else
        local.get 6
        call 38
        local.tee 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 9
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          local.tee 5
          call 33
          drop
          local.get 5
          if  ;; label = @4
            local.get 3
            i32.const 0
            local.get 5
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 9
        i32.store offset=8
        local.get 0
        local.get 6
        i32.store offset=4
        local.get 6
        local.set 5
        local.get 8
        i32.load
      end
      local.tee 3
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 7
        i32.const 2
        i32.shl
        local.tee 6
        local.get 0
        i32.load offset=8
        i32.add
        local.get 1
        i32.load offset=8
        local.get 6
        i32.add
        local.get 3
        local.get 7
        i32.sub
        i32.const 2
        i32.shl
        call 33
        drop
        local.get 0
        i32.load offset=4
        local.set 5
        local.get 1
        i32.load offset=4
      else
        local.get 3
      end
      local.tee 3
      local.get 5
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        local.get 5
        local.get 3
        i32.sub
        i32.const 2
        i32.shl
        call 35
        drop
      end
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.set 6
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 0
        i32.load offset=8
        local.set 1
        local.get 7
        i32.const 1
        i32.and
        local.set 9
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 2
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 7
          i32.const -2
          i32.and
          local.set 8
          i32.const 0
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            local.tee 4
            i32.add
            i32.load
            local.tee 10
            local.get 3
            i32.sub
            local.set 11
            local.get 1
            local.get 4
            i32.add
            local.get 11
            local.get 4
            local.get 6
            i32.add
            i32.load
            local.tee 12
            i32.sub
            i32.store
            local.get 1
            local.get 4
            i32.const 4
            i32.or
            local.tee 4
            i32.add
            local.get 4
            local.get 5
            i32.add
            i32.load
            local.tee 13
            local.get 11
            local.get 12
            i32.lt_u
            local.get 3
            local.get 10
            i32.gt_u
            i32.add
            local.tee 3
            i32.sub
            local.tee 10
            local.get 4
            local.get 6
            i32.add
            i32.load
            local.tee 4
            i32.sub
            i32.store
            local.get 4
            local.get 10
            i32.gt_u
            local.get 3
            local.get 13
            i32.gt_u
            i32.add
            local.set 3
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 8
            i32.const 2
            i32.sub
            local.tee 8
            br_if 0 (;@4;)
          end
        end
        local.get 9
        if (result i32)  ;; label = @3
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.get 2
          local.get 5
          i32.add
          i32.load
          local.tee 5
          local.get 3
          i32.sub
          local.tee 4
          local.get 2
          local.get 6
          i32.add
          i32.load
          local.tee 2
          i32.sub
          i32.store
          local.get 2
          local.get 4
          i32.gt_u
          local.get 3
          local.get 5
          i32.gt_u
          i32.add
        else
          local.get 3
        end
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 7
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            i32.load
            br_if 1 (;@3;)
            local.get 3
            i32.const -1
            i32.store
            i32.const -10
            local.set 3
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        i32.const -10
        local.set 3
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        local.get 1
        i32.load
        i32.const 1
        i32.sub
        i32.store
      end
      local.get 0
      i32.const 1
      i32.store
      i32.const 0
      local.set 3
    end
    local.get 3
    return)
  (func (;21;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 6
          local.get 2
          i32.load
          i32.mul
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.tee 3
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.get 3
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 2
            i32.load offset=4
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.tee 5
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=8
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 3
            local.get 5
            i32.gt_u
            br_if 1 (;@3;)
            local.get 3
            local.get 5
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.eqz
                br_if 3 (;@3;)
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 2
                i32.shl
                local.tee 4
                local.get 1
                i32.load offset=8
                i32.add
                i32.load
                local.tee 5
                local.get 2
                i32.load offset=8
                local.get 4
                i32.add
                i32.load
                local.tee 4
                i32.gt_u
                br_if 3 (;@3;)
                local.get 4
                local.get 5
                i32.le_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 2
            local.get 1
            call 20
            local.tee 3
            br_if 3 (;@1;)
            i32.const 0
            local.get 6
            i32.sub
            local.set 6
            br 2 (;@2;)
          end
          local.get 0
          local.get 1
          local.get 2
          call 19
          local.tee 3
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 2
        call 20
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 6
      i32.store
      i32.const 0
      local.set 3
    end
    local.get 3
    return)
  (func (;22;) (type 1) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store offset=20
    local.get 2
    i32.const 1
    i32.store offset=16
    local.get 2
    i32.const 1
    i32.store offset=12
    local.get 2
    local.get 2
    i32.const 12
    i32.add
    i32.store offset=24
    local.get 0
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    call 21
    local.set 0
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;23;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=24
    local.get 4
    i32.const 1
    i32.store offset=16
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 1
    i32.store
    local.get 4
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        local.get 0
        call 4
        local.tee 3
        br_if 1 (;@1;)
        local.get 4
        i32.const 16
        i32.add
      else
        local.get 1
      end
      local.set 1
      local.get 0
      local.get 2
      i32.eq
      if (result i32)  ;; label = @2
        local.get 4
        local.get 0
        call 4
        local.tee 3
        br_if 1 (;@1;)
        local.get 4
      else
        local.get 2
      end
      local.set 2
      local.get 1
      i32.load offset=4
      local.set 3
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          i32.const 1
          local.get 3
          local.tee 9
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.load offset=8
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        i32.const 0
      end
      local.set 10
      local.get 2
      i32.load offset=4
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.tee 7
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 10
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.get 7
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      i32.const -16
      local.set 3
      local.get 7
      local.get 9
      i32.add
      local.tee 5
      i32.const 10000
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 0
            i32.load offset=4
            local.tee 8
            i32.gt_u
            if  ;; label = @5
              local.get 5
              call 38
              local.tee 11
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=8
              local.tee 6
              if  ;; label = @6
                local.get 11
                local.get 6
                local.get 8
                i32.const 2
                i32.shl
                local.tee 3
                call 33
                drop
                local.get 3
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  local.get 3
                  i32.const 64
                  i32.load
                  call_indirect (type 0)
                  drop
                end
                local.get 0
                i32.load offset=8
                call 37
              end
              local.get 0
              local.get 11
              i32.store offset=8
              local.get 0
              local.get 5
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 8
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          i32.const 2
          i32.shl
          local.set 3
          local.get 0
          i32.load offset=8
          local.set 5
          br 1 (;@2;)
        end
        i32.const 1
        call 38
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        local.get 5
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store offset=4
        i32.const 4
        local.set 3
      end
      local.get 5
      i32.const 0
      local.get 3
      call 35
      drop
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.const 0
      i32.store
      local.get 0
      i32.const 1
      i32.store
      block  ;; label = @2
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 1
        i32.load offset=8
        local.get 8
        local.get 7
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 2
        i32.load offset=8
        local.get 6
        i32.add
        i32.load
        call 10
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 9
          local.get 1
          i32.load offset=8
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.shl
          local.tee 6
          local.get 0
          i32.load offset=8
          i32.add
          local.get 2
          i32.load offset=8
          local.get 6
          i32.add
          i32.load
          call 10
          local.get 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 10
      if (result i32)  ;; label = @2
        i32.const 1
      else
        local.get 2
        i32.load
        local.get 1
        i32.load
        i32.mul
      end
      i32.store
      i32.const 0
      local.set 3
    end
    local.get 4
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 4
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 4
      i32.load offset=8
      call 37
    end
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 1
    i32.store
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    i32.load offset=24
    local.tee 0
    if  ;; label = @1
      local.get 4
      i32.load offset=20
      i32.const 2
      i32.shl
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 4
      i32.load offset=24
      call 37
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    return)
  (func (;24;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.load offset=4
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 2
      i32.load
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      i32.const -10
      return
    end
    block  ;; label = @1
      i32.const 0
      local.get 0
      local.get 1
      local.get 2
      call 12
      local.tee 3
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=8
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          local.get 2
          call 9
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      loop  ;; label = @2
        local.get 1
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 3
          i32.const 1
          i32.sub
          local.tee 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.load offset=4
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.tee 4
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.get 4
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 3
            local.get 4
            i32.gt_u
            if  ;; label = @5
              local.get 0
              i32.load
              local.set 1
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.lt_u
            if  ;; label = @5
              i32.const 0
              local.get 2
              i32.load
              i32.sub
              local.set 1
              br 1 (;@4;)
            end
            local.get 2
            i32.load
            local.set 4
            block  ;; label = @5
              local.get 0
              i32.load
              local.tee 1
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 4
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                br 1 (;@5;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              br 4 (;@1;)
            end
            loop  ;; label = @5
              local.get 3
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.const 2
              i32.shl
              local.tee 4
              local.get 0
              i32.load offset=8
              i32.add
              i32.load
              local.tee 5
              local.get 2
              i32.load offset=8
              local.get 4
              i32.add
              i32.load
              local.tee 4
              i32.gt_u
              br_if 1 (;@4;)
              local.get 4
              local.get 5
              i32.le_u
              br_if 0 (;@5;)
            end
            i32.const 0
            local.get 1
            i32.sub
            local.set 1
          end
          i32.const 0
          local.set 3
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 0
        local.get 2
        call 21
        local.tee 3
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 1
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 3
    return)
  (func (;25;) (type 7) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 848
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.load offset=4
    local.tee 14
    local.set 6
    block  ;; label = @1
      loop  ;; label = @2
        i32.const -4
        local.set 7
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=8
        local.tee 15
        local.get 6
        i32.const 1
        i32.sub
        local.tee 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 3
      i32.load
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 15
      i32.load
      local.tee 13
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 8
      local.set 6
      block  ;; label = @2
        loop  ;; label = @3
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=8
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 2
        i32.load
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 8
      if  ;; label = @2
        local.get 2
        i32.load offset=8
        local.set 9
        local.get 8
        local.set 6
        block (result i32)  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.load
              local.set 10
              i32.const 32
              br 2 (;@3;)
            end
            local.get 9
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 10
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 6
          i32.const 5
          i32.shl
          i32.const 32
          i32.add
        end
        local.set 12
        i32.const 0
        local.set 6
        local.get 10
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          i32.const -2147483648
          local.set 9
          loop  ;; label = @4
            local.get 6
            local.tee 11
            i32.const 30
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 9
              i32.const 1
              i32.shr_u
              local.tee 9
              local.get 10
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 11
          i32.const -1
          i32.xor
        else
          i32.const 0
        end
        local.get 12
        i32.add
        i32.const 8192
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 14
      if  ;; label = @2
        local.get 14
        local.set 6
        block (result i32)  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 13
              local.set 9
              i32.const 32
              br 2 (;@3;)
            end
            local.get 15
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 6
          i32.const 5
          i32.shl
          i32.const 32
          i32.add
        end
        local.set 15
        i32.const 0
        local.set 6
        local.get 9
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          i32.const -2147483648
          local.set 11
          loop  ;; label = @4
            local.get 6
            local.tee 10
            i32.const 30
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 11
              i32.const 1
              i32.shr_u
              local.tee 11
              local.get 9
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 10
          i32.const -1
          i32.xor
        else
          i32.const 0
        end
        local.get 15
        i32.add
        i32.const 8192
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 0
      i32.store offset=824
      local.get 5
      i32.const 1
      i32.store offset=816
      local.get 5
      i32.const 0
      i32.store offset=820
      local.get 5
      i32.const 0
      i32.store offset=808
      local.get 5
      i32.const 1
      i32.store offset=800
      local.get 5
      i32.const 0
      i32.store offset=804
      local.get 5
      i32.const 0
      i32.store offset=8
      local.get 5
      i32.const 1
      i32.store
      local.get 5
      i32.const 0
      i32.store offset=4
      local.get 5
      i32.const 0
      i32.store offset=24
      local.get 5
      i32.const 1
      i32.store offset=16
      local.get 5
      i32.const 0
      i32.store offset=20
      local.get 5
      i32.const 32
      i32.add
      i32.const 0
      i32.const 768
      call 35
      drop
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 2
        i32.load offset=8
        local.set 6
        block (result i32)  ;; label = @3
          loop  ;; label = @4
            local.get 8
            i32.const 1
            i32.sub
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load
              local.set 11
              i32.const 32
              br 2 (;@3;)
            end
            local.get 6
            local.get 8
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 8
          i32.const 5
          i32.shl
          i32.const 32
          i32.add
        end
        local.set 9
        i32.const 0
        local.set 6
        i32.const 6
        local.get 11
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          i32.const -2147483648
          local.set 10
          loop  ;; label = @4
            local.get 6
            local.tee 7
            i32.const 30
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 10
              i32.const 1
              i32.shr_u
              local.tee 10
              local.get 11
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 7
          i32.const -1
          i32.xor
        else
          i32.const 0
        end
        local.get 9
        i32.add
        local.tee 6
        i32.const 671
        i32.gt_u
        br_if 0 (;@2;)
        drop
        i32.const 5
        local.get 6
        i32.const 239
        i32.gt_u
        br_if 0 (;@2;)
        drop
        i32.const 4
        local.get 6
        i32.const 79
        i32.gt_u
        br_if 0 (;@2;)
        drop
        i32.const 3
        i32.const 1
        local.get 6
        i32.const 23
        i32.gt_u
        select
      end
      local.set 11
      i32.const -16
      local.set 7
      block  ;; label = @2
        local.get 14
        i32.const 1
        i32.add
        local.tee 6
        i32.const 10000
        i32.gt_u
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.load offset=4
        local.tee 9
        i32.gt_u
        if  ;; label = @3
          local.get 6
          call 38
          local.tee 10
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.tee 7
          if  ;; label = @4
            local.get 10
            local.get 7
            local.get 9
            i32.const 2
            i32.shl
            local.tee 9
            call 33
            drop
            local.get 9
            if  ;; label = @5
              local.get 7
              i32.const 0
              local.get 9
              i32.const 64
              i32.load
              call_indirect (type 0)
              drop
            end
            local.get 0
            i32.load offset=8
            call 37
          end
          local.get 0
          local.get 10
          i32.store offset=8
          local.get 0
          local.get 6
          i32.store offset=4
        end
        local.get 5
        i32.const 32
        i32.add
        i32.const 12
        i32.or
        local.tee 15
        local.get 6
        call 3
        local.tee 7
        br_if 0 (;@2;)
        local.get 5
        i32.const 800
        i32.add
        local.get 6
        i32.const 1
        i32.shl
        call 3
        local.tee 7
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.tee 24
        i32.const -1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 5
          local.get 1
          call 4
          local.tee 7
          br_if 1 (;@2;)
          local.get 5
          i32.const 1
          i32.store
          local.get 5
        else
          local.get 1
        end
        local.set 1
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 4
                i32.load offset=8
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 816
              i32.add
              i32.const 1
              call 5
              local.tee 7
              br_if 3 (;@2;)
              local.get 5
              i32.const 816
              i32.add
              local.get 3
              i32.load offset=4
              i32.const 6
              i32.shl
              call 15
              local.tee 7
              br_if 3 (;@2;)
              local.get 5
              i32.const 816
              i32.add
              local.tee 6
              local.get 6
              local.get 3
              call 24
              local.tee 7
              br_if 3 (;@2;)
              local.get 4
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.const 816
              i32.add
              local.set 6
              local.get 4
              br 1 (;@4;)
            end
            local.get 4
            local.set 6
            local.get 5
            i32.const 816
            i32.add
          end
          local.set 7
          local.get 6
          i32.load
          local.set 9
          local.get 7
          local.get 6
          i32.load offset=4
          local.set 10
          local.get 9
          i32.store
          local.get 7
          local.get 10
          i32.store offset=4
          local.get 7
          i32.const 8
          i32.add
          local.get 6
          i32.const 8
          i32.add
          i32.load
          i32.store
        end
        block  ;; label = @3
          local.get 1
          local.get 3
          call 17
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 15
            local.get 1
            local.get 3
            call 24
            local.tee 7
            br_if 2 (;@2;)
            local.get 15
            local.get 3
            i32.load offset=4
            i32.const 1
            i32.add
            call 3
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 15
          local.get 1
          call 4
          local.tee 7
          br_if 1 (;@2;)
        end
        local.get 15
        local.get 5
        i32.const 816
        i32.add
        local.tee 1
        local.get 3
        i32.const 2
        i32.const 2
        local.get 13
        i32.const 1
        i32.shl
        i32.const 4
        i32.add
        i32.const 8
        i32.and
        local.get 13
        i32.add
        local.tee 6
        local.get 13
        i32.mul
        i32.sub
        local.get 6
        i32.mul
        local.tee 6
        local.get 13
        i32.mul
        i32.sub
        local.get 6
        i32.mul
        local.tee 6
        local.get 13
        i32.mul
        i32.const 2
        i32.sub
        local.get 6
        i32.mul
        local.tee 13
        local.get 5
        i32.const 800
        i32.add
        call 26
        local.get 0
        local.get 1
        call 4
        local.tee 7
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.store offset=844
        local.get 5
        i32.const 1
        i32.store offset=832
        local.get 5
        i32.const 1
        i32.store offset=836
        local.get 5
        local.get 5
        i32.const 844
        i32.add
        i32.store offset=840
        local.get 0
        local.get 5
        i32.const 832
        i32.add
        local.get 3
        local.get 13
        local.get 5
        i32.const 800
        i32.add
        call 26
        block  ;; label = @3
          local.get 11
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 32
          i32.add
          i32.const 1
          local.get 11
          i32.const 1
          i32.sub
          local.tee 6
          i32.shl
          local.tee 10
          i32.const 12
          i32.mul
          i32.add
          local.tee 1
          local.get 3
          i32.load offset=4
          i32.const 1
          i32.add
          call 3
          local.tee 7
          br_if 1 (;@2;)
          local.get 1
          local.get 15
          call 4
          local.tee 7
          br_if 1 (;@2;)
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 1
            local.get 1
            local.get 3
            local.get 13
            local.get 5
            i32.const 800
            i32.add
            call 26
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
          i32.const 1
          i32.add
          local.tee 6
          local.get 11
          i32.shr_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.const 32
            i32.add
            local.get 6
            i32.const 12
            i32.mul
            i32.add
            local.tee 1
            local.get 3
            i32.load offset=4
            i32.const 1
            i32.add
            call 3
            local.tee 7
            br_if 2 (;@2;)
            local.get 1
            local.get 5
            i32.const 32
            i32.add
            local.get 10
            i32.const 12
            i32.mul
            i32.add
            call 4
            local.tee 7
            br_if 2 (;@2;)
            local.get 1
            local.get 15
            local.get 3
            local.get 13
            local.get 5
            i32.const 800
            i32.add
            call 26
            local.get 6
            local.tee 10
            i32.const 1
            i32.add
            local.tee 6
            local.get 11
            i32.shr_u
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        i32.const 1
        local.get 11
        i32.shl
        local.set 22
        local.get 2
        i32.load offset=4
        local.set 10
        i32.const 0
        local.set 1
        i32.const 0
        local.set 6
        i32.const 0
        local.set 8
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 7
          local.set 9
          local.get 6
          if (result i32)  ;; label = @4
            local.get 6
          else
            local.get 10
            i32.eqz
            if  ;; label = @5
              local.get 8
              if  ;; label = @6
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 0
                  local.get 0
                  local.get 3
                  local.get 13
                  local.get 5
                  i32.const 800
                  i32.add
                  call 26
                  local.get 1
                  i32.const 1
                  i32.shl
                  local.tee 1
                  local.get 22
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    local.get 3
                    local.get 13
                    local.get 5
                    i32.const 800
                    i32.add
                    call 26
                  end
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.const 1
              i32.store offset=844
              local.get 5
              i32.const 1
              i32.store offset=832
              local.get 5
              i32.const 1
              i32.store offset=836
              local.get 5
              local.get 5
              i32.const 844
              i32.add
              i32.store offset=840
              local.get 0
              local.get 5
              i32.const 832
              i32.add
              local.get 3
              local.get 13
              local.get 5
              i32.const 800
              i32.add
              call 26
              i32.const 0
              local.set 7
              local.get 24
              i32.const -1
              i32.ne
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=4
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=8
              i32.load8_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.const -1
              i32.store
              local.get 0
              local.get 3
              local.get 0
              call 9
              local.set 7
              br 3 (;@2;)
            end
            local.get 10
            i32.const 1
            i32.sub
            local.set 10
            i32.const 32
          end
          local.set 6
          i32.const 0
          local.set 7
          local.get 2
          i32.load offset=8
          local.get 10
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          i32.shr_u
          i32.const 1
          i32.and
          local.tee 14
          local.get 9
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 9
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 14
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            local.get 3
            local.get 13
            local.get 5
            i32.const 800
            i32.add
            call 26
            i32.const 1
            local.set 7
            br 1 (;@3;)
          end
          local.get 14
          local.get 11
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          i32.sub
          i32.shl
          local.get 1
          i32.or
          local.set 1
          i32.const 2
          local.set 7
          i32.const 0
          local.set 9
          local.get 8
          local.get 11
          i32.ne
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            local.get 0
            local.get 3
            local.get 13
            local.get 5
            i32.const 800
            i32.add
            call 26
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          block (result i32)  ;; label = @4
            i32.const 0
            local.set 7
            i32.const -110
            local.get 22
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 5
            i32.const 16
            i32.add
            local.set 9
            local.get 5
            i32.const 32
            i32.add
            local.set 25
            block  ;; label = @5
              loop  ;; label = @6
                local.get 1
                local.get 7
                i32.eq
                local.set 14
                i32.const 0
                local.set 12
                block  ;; label = @7
                  local.get 9
                  local.get 25
                  local.get 7
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 16
                  i32.load offset=4
                  call 3
                  local.tee 26
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 14
                  i32.const 1
                  i32.shl
                  local.tee 8
                  local.get 16
                  i32.load
                  i32.const 1
                  i32.add
                  i32.and
                  local.get 9
                  i32.load
                  i32.const 1
                  i32.add
                  local.get 8
                  i32.const -1
                  i32.xor
                  i32.and
                  i32.add
                  i32.const 1
                  i32.sub
                  i32.store
                  local.get 9
                  i32.load offset=8
                  local.set 18
                  block  ;; label = @8
                    local.get 16
                    i32.load offset=4
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 14
                    i32.const 1
                    i32.sub
                    local.set 17
                    i32.const 0
                    local.get 14
                    i32.sub
                    local.set 19
                    local.get 16
                    i32.load offset=8
                    local.set 16
                    local.get 8
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      i32.const -2
                      i32.and
                      local.set 20
                      loop  ;; label = @10
                        local.get 18
                        local.get 12
                        i32.const 2
                        i32.shl
                        local.tee 21
                        i32.add
                        local.tee 23
                        local.get 23
                        i32.load
                        local.get 17
                        i32.and
                        local.get 16
                        local.get 21
                        i32.add
                        i32.load
                        local.get 19
                        i32.and
                        i32.or
                        i32.store
                        local.get 18
                        local.get 21
                        i32.const 4
                        i32.or
                        local.tee 21
                        i32.add
                        local.tee 23
                        local.get 23
                        i32.load
                        local.get 17
                        i32.and
                        local.get 16
                        local.get 21
                        i32.add
                        i32.load
                        local.get 19
                        i32.and
                        i32.or
                        i32.store
                        local.get 12
                        i32.const 2
                        i32.add
                        local.set 12
                        local.get 20
                        i32.const 2
                        i32.sub
                        local.tee 20
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 18
                    local.get 12
                    i32.const 2
                    i32.shl
                    local.tee 12
                    i32.add
                    local.tee 20
                    local.get 20
                    i32.load
                    local.get 17
                    i32.and
                    local.get 12
                    local.get 16
                    i32.add
                    i32.load
                    local.get 19
                    i32.and
                    i32.or
                    i32.store
                  end
                  local.get 9
                  i32.load offset=4
                  local.tee 16
                  local.get 8
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 16
                  local.get 8
                  i32.const -1
                  i32.xor
                  i32.add
                  local.set 17
                  local.get 16
                  local.get 8
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 12
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 18
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 19
                      i32.const 0
                      local.get 19
                      i32.load
                      local.get 14
                      select
                      i32.store
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 8
                      local.get 12
                      i32.const 1
                      i32.sub
                      local.tee 12
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 17
                  i32.const 3
                  i32.lt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 18
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 12
                    i32.const 0
                    local.get 12
                    i32.load
                    local.get 14
                    select
                    i32.store
                    local.get 12
                    i32.const 4
                    i32.add
                    local.tee 17
                    i32.const 0
                    local.get 17
                    i32.load
                    local.get 14
                    select
                    i32.store
                    local.get 12
                    i32.const 8
                    i32.add
                    local.tee 17
                    i32.const 0
                    local.get 17
                    i32.load
                    local.get 14
                    select
                    i32.store
                    local.get 12
                    i32.const 12
                    i32.add
                    local.tee 12
                    i32.const 0
                    local.get 12
                    i32.load
                    local.get 14
                    select
                    i32.store
                    local.get 8
                    i32.const 4
                    i32.add
                    local.tee 8
                    local.get 16
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 26
                local.tee 8
                br_if 1 (;@5;)
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 22
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 0
              br 1 (;@4;)
            end
            local.get 8
          end
          local.tee 7
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          i32.const 16
          i32.add
          local.get 3
          local.get 13
          local.get 5
          i32.const 800
          i32.add
          call 26
          i32.const 1
          local.set 7
          i32.const 0
          local.set 1
          i32.const 0
          local.set 8
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const 1
      local.get 11
      i32.const 1
      i32.sub
      i32.shl
      local.tee 3
      local.get 11
      i32.shr_u
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.const 32
          i32.add
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.tee 0
          i32.const 8
          i32.add
          local.set 1
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 6
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 6
              i32.const 64
              i32.load
              call_indirect (type 0)
              drop
            end
            local.get 1
            i32.load
            call 37
          end
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 0
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 11
          i32.shr_u
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 52
      i32.add
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.add
        i32.load
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 5
        i32.load offset=52
        call 37
      end
      local.get 5
      i32.const 0
      i32.store offset=52
      local.get 5
      i32.const 1
      i32.store offset=44
      local.get 5
      i32.const 0
      i32.store offset=48
      local.get 5
      i32.load offset=808
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.load offset=804
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 0
        call 37
      end
      local.get 5
      i32.const 0
      i32.store offset=808
      local.get 5
      i32.const 1
      i32.store offset=800
      local.get 5
      i32.const 0
      i32.store offset=804
      local.get 5
      i32.load offset=8
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 5
        i32.load offset=8
        call 37
      end
      local.get 5
      i32.const 0
      i32.store offset=8
      local.get 5
      i32.const 1
      i32.store
      local.get 5
      i32.const 0
      i32.store offset=4
      local.get 5
      i32.load offset=24
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.load offset=20
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 5
        i32.load offset=24
        call 37
      end
      local.get 5
      i32.const 0
      i32.store offset=24
      local.get 5
      i32.const 1
      i32.store offset=16
      local.get 5
      i32.const 0
      i32.store offset=20
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.load offset=8
        br_if 1 (;@1;)
      end
      local.get 5
      i32.load offset=824
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.load offset=820
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 5
        i32.load offset=824
        call 37
      end
      local.get 5
      i32.const 1
      i32.store offset=816
    end
    local.get 5
    i32.const 848
    i32.add
    global.set 0
    local.get 7
    return)
  (func (;26;) (type 8) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.load offset=8
    i32.const 0
    local.get 4
    i32.load offset=4
    i32.const 2
    i32.shl
    call 35
    drop
    local.get 4
    i32.load offset=8
    local.set 4
    local.get 2
    i32.load offset=4
    local.tee 7
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 5
      local.get 7
      local.get 5
      local.get 7
      i32.lt_u
      select
      local.set 8
      local.get 7
      i32.const 1
      i32.add
      i32.const 2
      i32.shl
      local.set 10
      loop  ;; label = @2
        local.get 4
        i32.load
        local.set 9
        local.get 1
        i32.load offset=8
        local.tee 5
        i32.load
        local.set 11
        local.get 8
        local.get 5
        local.get 4
        local.get 0
        i32.load offset=8
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        call 10
        local.get 7
        local.get 2
        i32.load offset=8
        local.get 4
        local.get 9
        local.get 5
        local.get 11
        i32.mul
        i32.add
        local.get 3
        i32.mul
        call 10
        local.get 4
        local.get 5
        i32.store
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 10
        i32.add
        i32.const 0
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=8
    local.get 4
    local.get 7
    i32.const 2
    i32.shl
    local.tee 1
    call 33
    drop
    local.get 1
    local.get 4
    i32.add
    local.tee 3
    i32.load
    i32.const 1
    i32.add
    local.set 1
    local.get 3
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 2
      local.get 7
      i32.const 1
      i32.and
      local.set 10
      block  ;; label = @2
        local.get 7
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 1
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 7
        i32.const -2
        i32.and
        local.set 5
        i32.const 0
        local.set 1
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.tee 9
          local.get 9
          i32.load
          local.tee 9
          local.get 6
          i32.sub
          local.tee 11
          local.get 2
          local.get 8
          i32.add
          i32.load
          local.tee 13
          i32.sub
          i32.store
          local.get 4
          local.get 8
          i32.const 4
          i32.or
          local.tee 8
          i32.add
          local.tee 12
          local.get 12
          i32.load
          local.tee 12
          local.get 11
          local.get 13
          i32.lt_u
          local.get 6
          local.get 9
          i32.gt_u
          i32.add
          local.tee 6
          i32.sub
          local.tee 9
          local.get 2
          local.get 8
          i32.add
          i32.load
          local.tee 8
          i32.sub
          i32.store
          local.get 8
          local.get 9
          i32.gt_u
          local.get 6
          local.get 12
          i32.gt_u
          i32.add
          local.set 6
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 5
          i32.const 2
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 10
      if (result i32)  ;; label = @2
        local.get 4
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.tee 5
        local.get 5
        i32.load
        local.tee 5
        local.get 6
        i32.sub
        local.tee 8
        local.get 1
        local.get 2
        i32.add
        i32.load
        local.tee 1
        i32.sub
        i32.store
        local.get 5
        local.get 6
        i32.lt_u
        local.get 1
        local.get 8
        i32.gt_u
        i32.add
      else
        local.get 6
      end
      local.set 6
      local.get 3
      i32.load
      local.set 1
    end
    local.get 3
    local.get 1
    local.get 6
    i32.sub
    local.tee 2
    i32.store
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 2
    i32.const 255
    i32.and
    local.set 3
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.sub
      local.set 2
      i32.const 0
      local.get 3
      i32.sub
      local.set 3
      local.get 7
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 7
        i32.const -2
        i32.and
        local.set 6
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.tee 8
          local.get 8
          i32.load
          local.get 2
          i32.and
          local.get 4
          local.get 5
          i32.add
          i32.load
          local.get 3
          i32.and
          i32.or
          i32.store
          local.get 1
          local.get 5
          i32.const 4
          i32.or
          local.tee 5
          i32.add
          local.tee 8
          local.get 8
          i32.load
          local.get 2
          i32.and
          local.get 4
          local.get 5
          i32.add
          i32.load
          local.get 3
          i32.and
          i32.or
          i32.store
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 6
          i32.const 2
          i32.sub
          local.tee 6
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 2
      i32.shl
      local.tee 0
      i32.add
      local.tee 1
      local.get 1
      i32.load
      local.get 2
      i32.and
      local.get 0
      local.get 4
      i32.add
      i32.load
      local.get 3
      i32.and
      i32.or
      i32.store
    end)
  (func (;27;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=24
    local.get 4
    i32.const 1
    i32.store offset=16
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 1
    i32.store
    local.get 4
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      call 4
      local.tee 3
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      call 4
      local.tee 3
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.load offset=20
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 4
        i32.load offset=24
        local.set 9
        block  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.const 32
            i32.add
            local.set 6
            local.get 9
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 5
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 3
                i32.shr_u
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 5
                  br 5 (;@2;)
                end
                local.get 5
                local.get 3
                i32.const 1
                i32.or
                i32.shr_u
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.or
                  local.set 5
                  br 5 (;@2;)
                end
                local.get 5
                local.get 3
                i32.const 2
                i32.or
                i32.shr_u
                i32.const 1
                i32.and
                br_if 1 (;@5;)
                local.get 5
                local.get 3
                i32.const 3
                i32.or
                i32.shr_u
                i32.const 1
                i32.and
                br_if 3 (;@3;)
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                i32.const 32
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 5
              local.get 6
              local.set 2
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 8
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 2
          i32.const 2
          i32.or
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.or
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=4
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          local.get 4
          i32.load offset=8
          local.set 11
          i32.const 0
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 6
                  local.get 11
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 9
                  i32.const 0
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 9
                      local.get 3
                      i32.shr_u
                      i32.const 1
                      i32.and
                      br_if 4 (;@5;)
                      local.get 9
                      local.get 3
                      i32.const 1
                      i32.or
                      i32.shr_u
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.or
                        local.set 2
                        br 5 (;@5;)
                      end
                      local.get 9
                      local.get 3
                      i32.const 2
                      i32.or
                      i32.shr_u
                      i32.const 1
                      i32.and
                      br_if 1 (;@8;)
                      local.get 9
                      local.get 3
                      i32.const 3
                      i32.or
                      i32.shr_u
                      i32.const 1
                      i32.and
                      br_if 3 (;@6;)
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      local.get 3
                      i32.const 4
                      i32.add
                      local.tee 3
                      i32.const 32
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 6
                    local.set 2
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 10
                    i32.ne
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                end
                local.get 2
                i32.const 2
                i32.or
                local.set 2
                br 1 (;@5;)
              end
              local.get 2
              i32.const 3
              i32.or
              local.set 2
            end
            local.get 2
            br_if 2 (;@2;)
          end
          local.get 10
          i32.const 134217727
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          local.get 11
          i32.load8_u
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        call 4
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.store offset=16
      local.get 4
      i32.const 1
      i32.store
      local.get 2
      local.get 5
      local.get 2
      local.get 5
      i32.lt_u
      select
      local.set 10
      loop  ;; label = @2
        local.get 4
        i32.load offset=24
        local.set 9
        local.get 8
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 9
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 4
                i32.load offset=16
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 5
                i32.const 0
                local.set 2
                i32.const 0
                local.set 7
                local.get 8
                i32.eqz
                br_if 3 (;@3;)
                loop  ;; label = @7
                  local.get 2
                  i32.const 32
                  i32.add
                  local.set 1
                  local.get 9
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 6
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.shr_u
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 2
                      local.set 5
                      br 6 (;@3;)
                    end
                    local.get 6
                    local.get 3
                    i32.const 1
                    i32.or
                    i32.shr_u
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.or
                      local.set 5
                      br 6 (;@3;)
                    end
                    local.get 6
                    local.get 3
                    i32.const 2
                    i32.or
                    i32.shr_u
                    i32.const 1
                    i32.and
                    br_if 3 (;@5;)
                    local.get 6
                    local.get 3
                    i32.const 3
                    i32.or
                    i32.shr_u
                    i32.const 1
                    i32.and
                    br_if 4 (;@4;)
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    i32.const 32
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 1
                  local.set 2
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 4
              local.get 10
              call 15
              local.tee 3
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              call 4
              local.set 3
              br 4 (;@1;)
            end
            local.get 2
            i32.const 2
            i32.or
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          i32.const 3
          i32.or
          local.set 5
        end
        local.get 4
        i32.const 16
        i32.add
        local.get 5
        call 16
        local.tee 3
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 4
          i32.load offset=4
          local.tee 6
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          i32.const 0
          local.set 1
          local.get 4
          i32.load offset=8
          local.set 7
          i32.const 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 32
              i32.add
              local.set 5
              local.get 7
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 8
              i32.const 0
              local.set 3
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  local.get 3
                  i32.shr_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.set 3
                    br 5 (;@3;)
                  end
                  local.get 8
                  local.get 3
                  i32.const 1
                  i32.or
                  i32.shr_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.or
                    local.set 3
                    br 5 (;@3;)
                  end
                  local.get 8
                  local.get 3
                  i32.const 2
                  i32.or
                  i32.shr_u
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  local.get 8
                  local.get 3
                  i32.const 3
                  i32.or
                  i32.shr_u
                  i32.const 1
                  i32.and
                  br_if 3 (;@4;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 3
                  i32.const 32
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.set 3
                local.get 5
                local.set 1
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 6
                i32.ne
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 1
            i32.const 2
            i32.or
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          i32.const 3
          i32.or
          local.set 3
        end
        local.get 4
        local.get 3
        call 16
        local.tee 3
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=24
        local.set 8
        local.get 4
        i32.load offset=20
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.tee 3
          if  ;; label = @4
            local.get 8
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 4
        i32.load offset=8
        local.set 6
        local.get 4
        i32.load offset=4
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.tee 2
                  if  ;; label = @8
                    local.get 6
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.tee 1
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.eqz
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 3
                i32.eqz
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                local.get 3
                i32.lt_u
                if  ;; label = @7
                  local.get 4
                  i32.load offset=16
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 2
                local.get 3
                i32.gt_u
                if  ;; label = @7
                  i32.const 0
                  local.get 4
                  i32.load
                  i32.sub
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 4
                i32.load
                local.set 1
                block  ;; label = @7
                  local.get 4
                  i32.load offset=16
                  local.tee 5
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.ge_s
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 5
                  br_if 3 (;@4;)
                end
                loop  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 2
                  i32.shl
                  local.tee 1
                  i32.add
                  i32.load
                  local.tee 2
                  local.get 1
                  local.get 6
                  i32.add
                  i32.load
                  local.tee 1
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 2
                  i32.le_u
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.get 5
                i32.sub
                local.set 5
              end
              local.get 5
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
            end
            local.get 4
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            local.get 4
            call 20
            local.tee 3
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=20
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 1
              call 38
              local.tee 1
              i32.eqz
              if  ;; label = @6
                i32.const -16
                local.set 3
                br 5 (;@1;)
              end
              local.get 4
              i32.load offset=24
              if  ;; label = @6
                local.get 4
                i32.load offset=24
                call 37
              end
              local.get 4
              local.get 1
              i32.store offset=24
              local.get 4
              i32.const 1
              i32.store offset=20
              local.get 1
              i32.const 0
              i32.store
              local.get 4
              i32.const 1
              i32.store offset=16
              local.get 4
              i32.load offset=20
              local.set 8
              br 3 (;@2;)
            end
            local.get 3
            i32.const 3
            i32.and
            local.set 8
            i32.const 0
            local.set 2
            local.get 4
            i32.load offset=24
            local.set 1
            local.get 3
            i32.const 1
            i32.sub
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const -4
              i32.and
              local.set 5
              loop  ;; label = @6
                local.get 3
                i32.const 2
                i32.shl
                local.get 1
                i32.add
                local.tee 6
                i32.const 4
                i32.sub
                local.tee 7
                local.get 2
                local.get 7
                i32.load
                local.tee 7
                i32.const 1
                i32.shr_u
                i32.or
                i32.store
                local.get 6
                i32.const 8
                i32.sub
                local.tee 2
                local.get 7
                i32.const 31
                i32.shl
                local.get 2
                i32.load
                local.tee 2
                i32.const 1
                i32.shr_u
                i32.or
                i32.store
                local.get 2
                i32.const 31
                i32.shl
                local.set 7
                local.get 6
                i32.const 12
                i32.sub
                local.tee 6
                i32.load
                local.set 2
                local.get 6
                local.get 2
                i32.const 1
                i32.shr_u
                local.get 7
                i32.or
                i32.store
                local.get 2
                i32.const 31
                i32.shl
                local.set 7
                local.get 1
                local.get 3
                i32.const 4
                i32.sub
                local.tee 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.set 2
                local.get 6
                local.get 2
                i32.const 1
                i32.shr_u
                local.get 7
                i32.or
                i32.store
                local.get 2
                i32.const 31
                i32.shl
                local.set 2
                local.get 5
                i32.const 4
                i32.sub
                local.tee 5
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.eqz
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 2
              local.set 6
              local.get 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 5
              i32.load
              local.set 2
              local.get 5
              local.get 2
              i32.const 1
              i32.shr_u
              local.get 6
              i32.or
              i32.store
              local.get 2
              i32.const 31
              i32.shl
              local.set 2
              local.get 8
              i32.const 1
              i32.sub
              local.tee 8
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.get 4
          local.get 4
          i32.const 16
          i32.add
          call 20
          local.tee 3
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=4
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 1
            call 38
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i32.const -16
              local.set 3
              br 4 (;@1;)
            end
            local.get 4
            i32.load offset=8
            if  ;; label = @5
              local.get 4
              i32.load offset=8
              call 37
            end
            local.get 4
            local.get 1
            i32.store offset=8
            local.get 4
            i32.const 1
            i32.store offset=4
            local.get 1
            i32.const 0
            i32.store
            local.get 4
            i32.const 1
            i32.store
            local.get 4
            i32.load offset=20
            local.set 8
            br 2 (;@2;)
          end
          local.get 3
          i32.const 3
          i32.and
          local.set 8
          i32.const 0
          local.set 2
          local.get 4
          i32.load offset=8
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const -4
            i32.and
            local.set 5
            loop  ;; label = @5
              local.get 3
              i32.const 2
              i32.shl
              local.get 1
              i32.add
              local.tee 6
              i32.const 4
              i32.sub
              local.tee 7
              local.get 2
              local.get 7
              i32.load
              local.tee 7
              i32.const 1
              i32.shr_u
              i32.or
              i32.store
              local.get 6
              i32.const 8
              i32.sub
              local.tee 2
              local.get 7
              i32.const 31
              i32.shl
              local.get 2
              i32.load
              local.tee 2
              i32.const 1
              i32.shr_u
              i32.or
              i32.store
              local.get 2
              i32.const 31
              i32.shl
              local.set 7
              local.get 6
              i32.const 12
              i32.sub
              local.tee 6
              i32.load
              local.set 2
              local.get 6
              local.get 2
              i32.const 1
              i32.shr_u
              local.get 7
              i32.or
              i32.store
              local.get 2
              i32.const 31
              i32.shl
              local.set 7
              local.get 1
              local.get 3
              i32.const 4
              i32.sub
              local.tee 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.load
              local.set 2
              local.get 6
              local.get 2
              i32.const 1
              i32.shr_u
              local.get 7
              i32.or
              i32.store
              local.get 2
              i32.const 31
              i32.shl
              local.set 2
              local.get 5
              i32.const 4
              i32.sub
              local.tee 5
              br_if 0 (;@5;)
            end
          end
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.set 6
            local.get 1
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.set 2
            local.get 5
            local.get 2
            i32.const 1
            i32.shr_u
            local.get 6
            i32.or
            i32.store
            local.get 2
            i32.const 31
            i32.shl
            local.set 2
            local.get 8
            i32.const 1
            i32.sub
            local.tee 8
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.load offset=20
        local.set 8
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4
    i32.load offset=24
    local.tee 0
    if  ;; label = @1
      local.get 4
      i32.load offset=20
      i32.const 2
      i32.shl
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 4
      i32.load offset=24
      call 37
    end
    local.get 4
    i32.const 0
    i32.store offset=24
    local.get 4
    i32.const 1
    i32.store offset=16
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 4
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 4
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 4
      i32.load offset=8
      call 37
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    return)
  (func (;28;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.shr_u
        local.get 1
        i32.const 3
        i32.and
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 4
              i32.const 64
              i32.load
              call_indirect (type 0)
              drop
            end
            local.get 0
            i32.load offset=8
            call 37
          end
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          i32.const 0
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.const 0
          local.get 3
          i32.const 2
          i32.shl
          call 35
          drop
          local.get 0
          i32.const 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 4
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 4
            i32.const 64
            i32.load
            call_indirect (type 0)
            drop
          end
          local.get 0
          i32.load offset=8
          call 37
        end
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        i32.const 0
        i32.store offset=4
        i32.const -16
        local.set 2
        local.get 3
        i32.const 10000
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        call 38
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=4
      end
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        i32.const -4
        local.set 2
        local.get 0
        i32.load offset=4
        local.get 3
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        i32.const 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 2
        local.get 1
        i32.sub
        local.tee 4
        call 35
        drop
        local.get 0
        i32.load offset=8
        local.get 2
        i32.add
        i32.const 0
        local.get 0
        i32.load offset=4
        local.get 3
        i32.sub
        i32.const 2
        i32.shl
        call 35
        drop
        i32.const 0
        local.get 0
        i32.load offset=8
        local.get 4
        i32.add
        local.get 1
        i32.const 1
        call_indirect (type 0)
        local.tee 2
        br_if 1 (;@1;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.set 0
        loop  ;; label = @3
          local.get 1
          i32.load
          local.set 2
          local.get 1
          local.get 0
          i32.load
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          local.get 3
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 3
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store
          local.get 0
          local.get 2
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          local.get 2
          i32.const 24
          i32.shl
          i32.or
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 2
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 0
          i32.const 4
          i32.sub
          local.tee 0
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 2
    return)
  (func (;29;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=4
    local.set 5
    block  ;; label = @1
      loop  ;; label = @2
        i32.const -4
        local.set 4
        local.get 5
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.tee 7
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 2
      i32.load
      local.set 5
      block  ;; label = @2
        local.get 6
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 7
          i32.load
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 5
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=120
      local.get 3
      i32.const 1
      i32.store offset=112
      local.get 3
      i32.const 0
      i32.store offset=116
      local.get 3
      i32.const 0
      i32.store offset=104
      local.get 3
      i32.const 1
      i32.store offset=96
      local.get 3
      i32.const 0
      i32.store offset=100
      local.get 3
      i32.const 0
      i32.store offset=88
      local.get 3
      i32.const 1
      i32.store offset=80
      local.get 3
      i32.const 0
      i32.store offset=84
      local.get 3
      i32.const 0
      i32.store offset=72
      local.get 3
      i32.const 1
      i32.store offset=64
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 3
      i32.const 0
      i32.store offset=136
      local.get 3
      i32.const 1
      i32.store offset=128
      local.get 3
      i32.const 0
      i32.store offset=132
      local.get 3
      i32.const 0
      i32.store offset=56
      local.get 3
      i32.const 1
      i32.store offset=48
      local.get 3
      i32.const 0
      i32.store offset=52
      local.get 3
      i32.const 0
      i32.store offset=40
      local.get 3
      i32.const 1
      i32.store offset=32
      local.get 3
      i32.const 0
      i32.store offset=36
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      i32.const 1
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i32.const 1
      i32.store
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 3
      i32.const 0
      i32.store offset=8
      block  ;; label = @2
        local.get 3
        i32.const 128
        i32.add
        local.get 1
        local.get 2
        call 27
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=136
        local.set 7
        local.get 3
        i32.load offset=132
        local.set 5
        loop  ;; label = @3
          i32.const -14
          local.set 4
          local.get 5
          local.tee 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 3
        i32.load offset=128
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 5
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 7
            i32.load
            local.tee 6
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 6
            br_if 1 (;@3;)
            i32.const 0
            local.get 5
            i32.sub
            local.set 5
          end
          local.get 5
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 112
        i32.add
        local.get 1
        local.get 2
        call 24
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 96
        i32.add
        local.get 3
        i32.const 112
        i32.add
        call 4
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 48
        i32.add
        local.get 2
        call 4
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 32
        i32.add
        local.get 2
        call 4
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 80
        i32.add
        i32.const 1
        call 5
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const -64
        i32.sub
        i32.const 0
        call 5
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 16
        i32.add
        i32.const 0
        call 5
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        call 5
        local.tee 4
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          i32.load offset=104
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 96
            i32.add
            i32.const 1
            call 16
            local.tee 4
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 3
              i32.load offset=88
              i32.load8_u
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=72
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 3
              i32.const 80
              i32.add
              local.tee 1
              local.get 1
              local.get 3
              i32.const 48
              i32.add
              call 9
              local.tee 4
              br_if 3 (;@2;)
              local.get 3
              i32.const -64
              i32.sub
              local.tee 1
              local.get 1
              local.get 3
              i32.const 112
              i32.add
              call 21
              local.tee 4
              br_if 3 (;@2;)
            end
            local.get 3
            i32.const 80
            i32.add
            i32.const 1
            call 16
            local.tee 4
            br_if 2 (;@2;)
            local.get 3
            i32.const -64
            i32.sub
            i32.const 1
            call 16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          loop  ;; label = @4
            local.get 3
            i32.load offset=40
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 32
              i32.add
              i32.const 1
              call 16
              local.tee 4
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 3
                i32.load offset=24
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  i32.load8_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 3
                i32.const 16
                i32.add
                local.tee 1
                local.get 1
                local.get 3
                i32.const 48
                i32.add
                call 9
                local.tee 4
                br_if 4 (;@2;)
                local.get 3
                local.get 3
                local.get 3
                i32.const 112
                i32.add
                call 21
                local.tee 4
                br_if 4 (;@2;)
              end
              local.get 3
              i32.const 16
              i32.add
              i32.const 1
              call 16
              local.tee 4
              br_if 3 (;@2;)
              local.get 3
              i32.const 1
              call 16
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          block  ;; label = @4
            local.get 3
            i32.const 96
            i32.add
            local.get 3
            i32.const 32
            i32.add
            call 17
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i32.const 96
              i32.add
              local.tee 1
              local.get 1
              local.get 3
              i32.const 32
              i32.add
              call 21
              local.tee 4
              br_if 3 (;@2;)
              local.get 3
              i32.const 80
              i32.add
              local.tee 1
              local.get 1
              local.get 3
              i32.const 16
              i32.add
              call 21
              local.tee 4
              br_if 3 (;@2;)
              local.get 3
              i32.const -64
              i32.sub
              local.tee 1
              local.get 1
              local.get 3
              call 21
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 3
            i32.const 32
            i32.add
            local.tee 1
            local.get 1
            local.get 3
            i32.const 96
            i32.add
            call 21
            local.tee 4
            br_if 2 (;@2;)
            local.get 3
            i32.const 16
            i32.add
            local.tee 1
            local.get 1
            local.get 3
            i32.const 80
            i32.add
            call 21
            local.tee 4
            br_if 2 (;@2;)
            local.get 3
            local.get 3
            local.get 3
            i32.const -64
            i32.sub
            call 21
            local.tee 4
            br_if 2 (;@2;)
          end
          local.get 3
          i32.const 96
          i32.add
          i32.const 0
          call 18
          br_if 0 (;@3;)
        end
        loop  ;; label = @3
          local.get 3
          i32.const 16
          i32.add
          i32.const 0
          call 18
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 16
              i32.add
              local.get 2
              call 17
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 3
                i32.const 16
                i32.add
                local.tee 1
                local.get 1
                local.get 2
                call 21
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
            end
            local.get 0
            local.get 3
            i32.const 16
            i32.add
            call 4
            local.set 4
            br 2 (;@2;)
          end
          local.get 3
          i32.const 16
          i32.add
          local.tee 1
          local.get 1
          local.get 2
          call 9
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.load offset=120
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=116
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=120
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=120
      local.get 3
      i32.const 1
      i32.store offset=112
      local.get 3
      i32.const 0
      i32.store offset=116
      local.get 3
      i32.load offset=104
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=100
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=104
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=104
      local.get 3
      i32.const 1
      i32.store offset=96
      local.get 3
      i32.const 0
      i32.store offset=100
      local.get 3
      i32.load offset=88
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=84
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=88
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=88
      local.get 3
      i32.const 1
      i32.store offset=80
      local.get 3
      i32.const 0
      i32.store offset=84
      local.get 3
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=68
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=72
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=72
      local.get 3
      i32.const 1
      i32.store offset=64
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 3
      i32.load offset=136
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=132
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=136
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=136
      local.get 3
      i32.const 1
      i32.store offset=128
      local.get 3
      i32.const 0
      i32.store offset=132
      local.get 3
      i32.load offset=56
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=52
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=56
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=56
      local.get 3
      i32.const 1
      i32.store offset=48
      local.get 3
      i32.const 0
      i32.store offset=52
      local.get 3
      i32.load offset=40
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=36
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=40
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=40
      local.get 3
      i32.const 1
      i32.store offset=32
      local.get 3
      i32.const 0
      i32.store offset=36
      local.get 3
      i32.load offset=24
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=20
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 1
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
        end
        local.get 3
        i32.load offset=24
        call 37
      end
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      i32.const 1
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 1
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 3
      i32.load offset=8
      call 37
    end
    local.get 3
    i32.const 144
    i32.add
    global.set 0
    local.get 4
    return)
  (func (;30;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    local.get 14
    local.tee 1
    i32.const 1
    i32.store
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.const 128
      call 28
      local.tee 3
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 1
          i32.const 124
          i32.add
          i32.load
          i32.const -1257966797
          i32.le_u
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.const 1
          i32.or
          i32.store
          i32.const 0
          local.set 6
          i32.const 0
          local.set 8
          i32.const 0
          local.set 10
          global.get 0
          i32.const 16
          i32.sub
          local.tee 12
          global.set 0
          local.get 12
          i32.const 1
          i32.store
          local.get 12
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.store offset=4
          local.get 12
          local.get 0
          i32.load offset=8
          local.tee 7
          i32.store offset=8
          local.get 3
          local.set 1
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                i32.const -14
                local.set 6
                br 2 (;@4;)
              end
              local.get 7
              local.get 1
              i32.const 1
              i32.sub
              local.tee 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 3
            local.set 1
            block  ;; label = @5
              loop  ;; label = @6
                local.get 1
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 0 (;@6;)
              end
              local.get 4
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
              local.get 7
              i32.load
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              i32.const -14
              local.set 6
              br 1 (;@4;)
            end
            local.get 3
            local.set 1
            block  ;; label = @5
              loop  ;; label = @6
                local.get 1
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 0 (;@6;)
              end
              local.get 4
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
              local.get 7
              i32.load
              i32.const 2
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 7
            i32.load
            local.tee 11
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const -14
              local.set 6
              br 1 (;@4;)
            end
            block  ;; label = @5
              loop  ;; label = @6
                local.get 8
                i32.const 2
                i32.shl
                i32.const 80
                i32.add
                i32.load
                local.set 13
                local.get 3
                local.set 1
                loop  ;; label = @7
                  i32.const 0
                  local.set 6
                  local.get 1
                  local.tee 4
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 7
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 4
                i32.const 1
                i32.le_u
                local.get 11
                local.get 13
                i32.le_u
                i32.and
                br_if 2 (;@4;)
                i32.const -14
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 13
                      i32.const 1
                      i32.sub
                      br_table 5 (;@4;) 1 (;@8;) 0 (;@9;)
                    end
                    i32.const 0
                    local.set 5
                    local.get 3
                    local.tee 1
                    i32.eqz
                    br_if 4 (;@4;)
                    loop  ;; label = @9
                      local.get 5
                      i32.const 16
                      i32.shl
                      local.get 7
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 4
                      i32.const 16
                      i32.shr_u
                      i32.or
                      local.get 13
                      i32.rem_u
                      i32.const 16
                      i32.shl
                      local.get 4
                      i32.const 65535
                      i32.and
                      i32.or
                      local.get 13
                      i32.rem_u
                      local.set 5
                      local.get 1
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.const 167
                  i32.eq
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
              end
              br 1 (;@4;)
            end
            i32.const 0
            local.set 3
            i32.const 0
            local.set 11
            i32.const 0
            local.set 13
            global.get 0
            i32.const 96
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            i32.const 0
            i32.store offset=72
            local.get 2
            i32.const 1
            i32.store offset=64
            local.get 2
            i32.const 0
            i32.store offset=68
            local.get 2
            i32.const 0
            i32.store offset=56
            local.get 2
            i32.const 1
            i32.store offset=48
            local.get 2
            i32.const 0
            i32.store offset=52
            local.get 2
            i32.const 0
            i32.store offset=40
            local.get 2
            i32.const 1
            i32.store offset=32
            local.get 2
            i32.const 0
            i32.store offset=36
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            i32.const 1
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.store offset=20
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 1
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=4
            local.get 2
            i32.const 1
            i32.store offset=80
            local.get 2
            i32.const 1
            i32.store offset=84
            local.get 2
            i32.const 1
            i32.store offset=76
            local.get 2
            local.get 2
            i32.const 76
            i32.add
            i32.store offset=88
            block  ;; label = @5
              local.get 2
              i32.const -64
              i32.sub
              local.get 12
              local.get 2
              i32.const 80
              i32.add
              call 21
              local.tee 1
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 2
                i32.load offset=68
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=72
                local.set 5
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 3
                    i32.const 32
                    i32.add
                    local.set 4
                    local.get 5
                    local.get 10
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 8
                    i32.const 0
                    local.set 1
                    block  ;; label = @9
                      loop  ;; label = @10
                        local.get 8
                        local.get 1
                        i32.shr_u
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 3
                          local.set 11
                          br 5 (;@6;)
                        end
                        local.get 8
                        local.get 1
                        i32.const 1
                        i32.or
                        i32.shr_u
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.or
                          local.set 11
                          br 5 (;@6;)
                        end
                        local.get 8
                        local.get 1
                        i32.const 2
                        i32.or
                        i32.shr_u
                        i32.const 1
                        i32.and
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 1
                        i32.const 3
                        i32.or
                        i32.shr_u
                        i32.const 1
                        i32.and
                        br_if 3 (;@7;)
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 1
                        i32.const 4
                        i32.add
                        local.tee 1
                        i32.const 32
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      local.set 3
                      local.get 10
                      i32.const 1
                      i32.add
                      local.tee 10
                      local.get 6
                      i32.ne
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                  end
                  local.get 3
                  i32.const 2
                  i32.or
                  local.set 11
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 3
                i32.or
                local.set 11
              end
              local.get 2
              i32.const 48
              i32.add
              local.get 2
              i32.const -64
              i32.sub
              call 4
              local.tee 1
              br_if 0 (;@5;)
              local.get 2
              i32.const 48
              i32.add
              local.get 11
              call 16
              local.tee 1
              br_if 0 (;@5;)
              loop  ;; label = @6
                i32.const 0
                local.set 7
                local.get 2
                i32.const 16
                i32.add
                local.get 12
                i32.load offset=4
                i32.const 2
                i32.shl
                call 28
                local.tee 1
                br_if 1 (;@5;)
                loop  ;; label = @7
                  i32.const 0
                  local.set 9
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.load offset=24
                    local.set 3
                    local.get 4
                    local.set 1
                    block (result i32)  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.load
                          local.set 10
                          i32.const 32
                          br 2 (;@9;)
                        end
                        local.get 3
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 10
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                      local.get 1
                      i32.const 5
                      i32.shl
                      i32.const 32
                      i32.add
                    end
                    local.set 6
                    i32.const 0
                    local.set 1
                    i32.const -2147483648
                    local.set 5
                    local.get 10
                    i32.const 0
                    i32.ge_s
                    if (result i32)  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        local.tee 3
                        i32.const 30
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.add
                          local.set 1
                          local.get 5
                          i32.const 1
                          i32.shr_u
                          local.tee 5
                          local.get 10
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 3
                      i32.const -1
                      i32.xor
                    else
                      i32.const 0
                    end
                    local.get 6
                    i32.add
                  else
                    i32.const 0
                  end
                  local.get 2
                  i32.load offset=68
                  local.tee 5
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.load offset=72
                    local.set 3
                    local.get 5
                    local.set 1
                    block (result i32)  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.load
                          local.set 9
                          i32.const 32
                          br 2 (;@9;)
                        end
                        local.get 3
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                      local.get 1
                      i32.const 5
                      i32.shl
                      i32.const 32
                      i32.add
                    end
                    local.set 8
                    i32.const 0
                    local.set 1
                    i32.const -2147483648
                    local.set 3
                    local.get 9
                    i32.const 0
                    i32.ge_s
                    if (result i32)  ;; label = @9
                      loop  ;; label = @10
                        local.get 1
                        local.tee 6
                        i32.const 30
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.add
                          local.set 1
                          local.get 3
                          i32.const 1
                          i32.shr_u
                          local.tee 3
                          local.get 9
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 6
                      i32.const -1
                      i32.xor
                    else
                      i32.const 0
                    end
                    local.get 8
                    i32.add
                  else
                    local.get 9
                  end
                  local.tee 9
                  i32.gt_u
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=24
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 3
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 1
                    local.get 1
                    i32.load
                    i32.const -1
                    local.get 3
                    i32.const 5
                    i32.shl
                    i32.const -1
                    i32.xor
                    local.get 9
                    i32.add
                    i32.shl
                    i32.const -1
                    i32.xor
                    i32.and
                    i32.store
                  end
                  local.get 7
                  i32.const 31
                  i32.eq
                  if  ;; label = @8
                    i32.const -14
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 2
                  i32.load offset=24
                  local.set 8
                  local.get 4
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    local.tee 1
                    if  ;; label = @9
                      local.get 8
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 2
                  i32.load offset=72
                  local.set 6
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 5
                          local.tee 3
                          if  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.const 1
                            i32.sub
                            local.tee 5
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.eqz
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          local.get 3
                          i32.gt_u
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.set 9
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 3
                          i32.lt_u
                          if  ;; label = @12
                            i32.const 0
                            local.get 2
                            i32.load offset=64
                            i32.sub
                            local.set 9
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=64
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.tee 9
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.ge_s
                              br_if 1 (;@12;)
                              br 4 (;@9;)
                            end
                            local.get 3
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 9
                            br_if 2 (;@10;)
                          end
                          loop  ;; label = @12
                            local.get 1
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 8
                            local.get 1
                            i32.const 1
                            i32.sub
                            local.tee 1
                            i32.const 2
                            i32.shl
                            local.tee 3
                            i32.add
                            i32.load
                            local.tee 5
                            local.get 3
                            local.get 6
                            i32.add
                            i32.load
                            local.tee 3
                            i32.gt_u
                            br_if 1 (;@11;)
                            local.get 3
                            local.get 5
                            i32.le_u
                            br_if 0 (;@12;)
                          end
                          i32.const 0
                          local.get 9
                          i32.sub
                          local.set 9
                        end
                        local.get 9
                        i32.const 0
                        i32.ge_s
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 4
                        local.tee 1
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 4
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.load offset=16
                      local.set 3
                      local.get 1
                      i32.const 1
                      i32.le_u
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.lt_s
                        br_if 1 (;@9;)
                        local.get 8
                        i32.load
                        i32.const 2
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 3
                        i32.eqz
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.const 0
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 16
                    i32.add
                    local.get 12
                    i32.load offset=4
                    i32.const 2
                    i32.shl
                    call 28
                    local.tee 1
                    i32.eqz
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 2
                i32.const 16
                i32.add
                local.tee 1
                local.get 1
                local.get 2
                i32.const 48
                i32.add
                local.get 12
                local.get 2
                call 25
                local.tee 1
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 2
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.const -64
                  i32.sub
                  call 17
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 16
                  i32.add
                  i32.const 1
                  call 18
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 7
                    local.get 2
                    i32.load offset=24
                    local.set 10
                    local.get 2
                    i32.load offset=20
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      local.tee 1
                      if  ;; label = @10
                        local.get 10
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      i32.load offset=72
                      local.set 6
                      local.get 2
                      i32.load offset=68
                      local.set 3
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.tee 4
                          if  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.const 1
                            i32.sub
                            local.tee 3
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.eqz
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          local.get 4
                          i32.gt_u
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 4
                          i32.lt_u
                          if  ;; label = @12
                            i32.const 0
                            local.get 2
                            i32.load offset=64
                            i32.sub
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=64
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.tee 4
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.ge_s
                              br_if 1 (;@12;)
                              br 3 (;@10;)
                            end
                            local.get 3
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 4
                            br_if 2 (;@10;)
                          end
                          loop  ;; label = @12
                            local.get 1
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 10
                            local.get 1
                            i32.const 1
                            i32.sub
                            local.tee 1
                            i32.const 2
                            i32.shl
                            local.tee 3
                            i32.add
                            i32.load
                            local.tee 5
                            local.get 3
                            local.get 6
                            i32.add
                            i32.load
                            local.tee 3
                            i32.gt_u
                            br_if 1 (;@11;)
                            local.get 3
                            local.get 5
                            i32.le_u
                            br_if 0 (;@12;)
                          end
                          i32.const 0
                          local.get 4
                          i32.sub
                          local.set 4
                        end
                        local.get 4
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      local.get 2
                      i32.const 32
                      i32.add
                      local.get 2
                      i32.const 16
                      i32.add
                      local.tee 1
                      local.get 1
                      call 23
                      local.tee 1
                      br_if 4 (;@5;)
                      local.get 2
                      i32.const 16
                      i32.add
                      local.get 2
                      i32.const 32
                      i32.add
                      local.get 12
                      call 24
                      local.tee 1
                      br_if 4 (;@5;)
                      local.get 2
                      i32.load offset=24
                      local.set 10
                      local.get 2
                      i32.load offset=20
                      local.tee 5
                      local.set 1
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 1
                          local.tee 3
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 10
                          local.get 1
                          i32.const 1
                          i32.sub
                          local.tee 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        local.get 2
                        i32.load offset=16
                        local.set 1
                        block  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          br_if 1 (;@10;)
                          local.get 10
                          i32.load
                          local.tee 3
                          i32.const 1
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 3
                          br_if 3 (;@8;)
                          i32.const 0
                          local.get 1
                          i32.sub
                          local.set 1
                        end
                        local.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 11
                        i32.lt_u
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 11
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.const -64
                  i32.sub
                  call 17
                  if  ;; label = @8
                    i32.const -14
                    local.set 1
                    br 3 (;@5;)
                  end
                  i32.const -14
                  local.set 1
                  local.get 2
                  i32.const 16
                  i32.add
                  i32.const 1
                  call 18
                  i32.eqz
                  br_if 2 (;@5;)
                end
                i32.const 0
                local.set 1
                local.get 13
                i32.const 1
                i32.add
                local.tee 13
                i32.const 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.load offset=72
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=68
              i32.const 2
              i32.shl
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 2
              i32.load offset=72
              call 37
            end
            local.get 2
            i32.const 0
            i32.store offset=72
            local.get 2
            i32.const 1
            i32.store offset=64
            local.get 2
            i32.const 0
            i32.store offset=68
            local.get 2
            i32.load offset=56
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=52
              i32.const 2
              i32.shl
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 2
              i32.load offset=56
              call 37
            end
            local.get 2
            i32.const 0
            i32.store offset=56
            local.get 2
            i32.const 1
            i32.store offset=48
            local.get 2
            i32.const 0
            i32.store offset=52
            local.get 2
            i32.load offset=40
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=36
              i32.const 2
              i32.shl
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 2
              i32.load offset=40
              call 37
            end
            local.get 2
            i32.const 0
            i32.store offset=40
            local.get 2
            i32.const 1
            i32.store offset=32
            local.get 2
            i32.const 0
            i32.store offset=36
            local.get 2
            i32.load offset=24
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=20
              i32.const 2
              i32.shl
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 2
              i32.load offset=24
              call 37
            end
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            i32.const 1
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.store offset=20
            local.get 2
            i32.load offset=8
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              i32.const 2
              i32.shl
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 3
                i32.const 64
                i32.load
                call_indirect (type 0)
                drop
              end
              local.get 2
              i32.load offset=8
              call 37
            end
            local.get 2
            i32.const 96
            i32.add
            global.set 0
            local.get 1
            local.set 6
          end
          local.get 12
          i32.const 16
          i32.add
          global.set 0
          local.get 6
          local.tee 3
          i32.const -14
          i32.eq
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 128
        call 28
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 14
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 14
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.const 0
        local.get 0
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
      end
      local.get 14
      i32.load offset=8
      call 37
    end
    local.get 14
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    return)
  (func (;31;) (type 2) (param i32) (result i32)
    (local i32 i32)
    i32.const -16512
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.const 8
      i32.add
      local.tee 1
      call 7
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.const 1024
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 5
      i32.shl
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load
        i32.const 1
        i32.and
      else
        i32.const 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 44
      i32.add
      local.tee 1
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 5
      i32.shl
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load
        i32.const 1
        i32.and
      else
        i32.const 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 56
      i32.add
      local.tee 1
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 5
      i32.shl
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load
        i32.const 1
        i32.and
      else
        i32.const 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 68
      i32.add
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 80
      i32.add
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 92
      i32.add
      i32.const 0
      call 18
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
    end
    local.get 2
    return)
  (func (;32;) (type 4) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 140
      i32.add
      call 2
      local.get 0
      i32.const 152
      i32.add
      call 2
      local.get 0
      i32.const 104
      i32.add
      call 2
      local.get 0
      i32.const 32
      i32.add
      call 2
      local.get 0
      i32.const 56
      i32.add
      call 2
      local.get 0
      i32.const 44
      i32.add
      call 2
      local.get 0
      i32.const 20
      i32.add
      call 2
      local.get 0
      i32.const 8
      i32.add
      call 2
      local.get 0
      i32.const 128
      i32.add
      call 2
      local.get 0
      i32.const 116
      i32.add
      call 2
      local.get 0
      i32.const 92
      i32.add
      call 2
      local.get 0
      i32.const 80
      i32.add
      call 2
      local.get 0
      i32.const 68
      i32.add
      call 2
    end)
  (func (;33;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 2
    i32.add
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.xor
          i32.const 3
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 3
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 0
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.load8_u
              i32.store8
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.const 3
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              local.get 3
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            i32.const 4
            i32.sub
            local.tee 4
            local.get 0
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.load8_u
              i32.store8
              local.get 2
              local.get 1
              i32.load8_u offset=1
              i32.store8 offset=1
              local.get 2
              local.get 1
              i32.load8_u offset=2
              i32.store8 offset=2
              local.get 2
              local.get 1
              i32.load8_u offset=3
              i32.store8 offset=3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 4
              i32.le_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 0
        local.set 2
      end
      block  ;; label = @2
        local.get 3
        i32.const -4
        i32.and
        local.tee 4
        i32.const 64
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const -64
        i32.add
        local.tee 5
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 1
          i32.load
          i32.store
          local.get 2
          local.get 1
          i32.load offset=4
          i32.store offset=4
          local.get 2
          local.get 1
          i32.load offset=8
          i32.store offset=8
          local.get 2
          local.get 1
          i32.load offset=12
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load offset=16
          i32.store offset=16
          local.get 2
          local.get 1
          i32.load offset=20
          i32.store offset=20
          local.get 2
          local.get 1
          i32.load offset=24
          i32.store offset=24
          local.get 2
          local.get 1
          i32.load offset=28
          i32.store offset=28
          local.get 2
          local.get 1
          i32.load offset=32
          i32.store offset=32
          local.get 2
          local.get 1
          i32.load offset=36
          i32.store offset=36
          local.get 2
          local.get 1
          i32.load offset=40
          i32.store offset=40
          local.get 2
          local.get 1
          i32.load offset=44
          i32.store offset=44
          local.get 2
          local.get 1
          i32.load offset=48
          i32.store offset=48
          local.get 2
          local.get 1
          i32.load offset=52
          i32.store offset=52
          local.get 2
          local.get 1
          i32.load offset=56
          i32.store offset=56
          local.get 2
          local.get 1
          i32.load offset=60
          i32.store offset=60
          local.get 1
          i32.const -64
          i32.sub
          local.set 1
          local.get 2
          i32.const -64
          i32.sub
          local.tee 2
          local.get 5
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 4
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 3
    i32.lt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    return)
  (func (;34;) (type 5) (result i32)
    i32.const 4864
    return)
  (func (;35;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8
      local.get 0
      local.get 2
      i32.add
      local.tee 3
      i32.const 1
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=2
      local.get 0
      local.get 1
      i32.store8 offset=1
      local.get 3
      i32.const 3
      i32.sub
      local.get 1
      i32.store8
      local.get 3
      i32.const 2
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=3
      local.get 3
      i32.const 4
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 0
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.add
      local.tee 3
      local.get 1
      i32.const 255
      i32.and
      i32.const 16843009
      i32.mul
      local.tee 1
      i32.store
      local.get 3
      local.get 2
      local.get 4
      i32.sub
      i32.const -4
      i32.and
      local.tee 4
      i32.add
      local.tee 2
      i32.const 4
      i32.sub
      local.get 1
      i32.store
      local.get 4
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 8
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 12
      i32.sub
      local.get 1
      i32.store
      local.get 4
      i32.const 25
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store offset=24
      local.get 3
      local.get 1
      i32.store offset=20
      local.get 3
      local.get 1
      i32.store offset=16
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const 16
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 20
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 24
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 28
      i32.sub
      local.get 1
      i32.store
      local.get 4
      local.get 3
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee 4
      i32.sub
      local.tee 2
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.const 1
      i32.const 1
      call 47
      local.set 5
      global.get 6
      local.set 6
      local.get 3
      local.get 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.store offset=24
        local.get 1
        local.get 6
        i32.store offset=28
        local.get 1
        local.get 5
        i32.store offset=16
        local.get 1
        local.get 6
        i32.store offset=20
        local.get 1
        local.get 5
        i32.store offset=8
        local.get 1
        local.get 6
        i32.store offset=12
        local.get 1
        local.get 5
        i32.store
        local.get 1
        local.get 6
        i32.store offset=4
        local.get 1
        i32.const 32
        i32.add
        local.set 1
        local.get 2
        i32.const 32
        i32.sub
        local.tee 2
        i32.const 31
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    return)
  (func (;36;) (type 2) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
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
                        block  ;; label = @11
                          local.get 0
                          i32.const 244
                          i32.le_u
                          if  ;; label = @12
                            i32.const 4868
                            i32.load
                            local.tee 7
                            i32.const 16
                            local.get 0
                            i32.const 11
                            i32.add
                            i32.const -8
                            i32.and
                            local.get 0
                            i32.const 11
                            i32.lt_u
                            select
                            local.tee 6
                            i32.const 3
                            i32.shr_u
                            local.tee 2
                            i32.shr_u
                            local.tee 1
                            i32.const 3
                            i32.and
                            if  ;; label = @13
                              local.get 1
                              i32.const -1
                              i32.xor
                              i32.const 1
                              i32.and
                              local.get 2
                              i32.add
                              local.tee 4
                              i32.const 3
                              i32.shl
                              local.tee 1
                              i32.const 4916
                              i32.add
                              i32.load
                              local.tee 3
                              i32.const 8
                              i32.add
                              local.set 0
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=8
                                local.tee 2
                                local.get 1
                                i32.const 4908
                                i32.add
                                local.tee 1
                                i32.eq
                                if  ;; label = @15
                                  i32.const 4868
                                  i32.const -2
                                  local.get 4
                                  call 49
                                  local.get 7
                                  i32.and
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 2
                                local.get 1
                                i32.store offset=12
                                local.get 1
                                local.get 2
                                i32.store offset=8
                              end
                              local.get 3
                              local.get 4
                              i32.const 3
                              i32.shl
                              local.tee 1
                              i32.const 3
                              i32.or
                              i32.store offset=4
                              local.get 1
                              local.get 3
                              i32.add
                              i32.const 4
                              i32.add
                              local.tee 1
                              local.get 1
                              i32.load
                              i32.const 1
                              i32.or
                              i32.store
                              br 12 (;@1;)
                            end
                            local.get 6
                            i32.const 4876
                            i32.load
                            local.tee 10
                            i32.le_u
                            br_if 1 (;@11;)
                            local.get 1
                            if  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  i32.const 2
                                  local.get 2
                                  i32.shl
                                  local.tee 0
                                  i32.const 0
                                  local.get 0
                                  i32.sub
                                  i32.or
                                  local.get 1
                                  local.get 2
                                  i32.shl
                                  i32.and
                                  local.tee 0
                                  i32.const 0
                                  local.get 0
                                  i32.sub
                                  i32.and
                                  i32.const 1
                                  i32.sub
                                  local.tee 0
                                  i32.const 12
                                  i32.shr_u
                                  i32.const 16
                                  i32.and
                                  local.set 2
                                  local.get 2
                                  local.get 0
                                  local.get 2
                                  i32.shr_u
                                  local.tee 1
                                  i32.const 5
                                  i32.shr_u
                                  i32.const 8
                                  i32.and
                                  local.tee 0
                                  i32.or
                                  local.get 1
                                  local.get 0
                                  i32.shr_u
                                  local.tee 1
                                  i32.const 2
                                  i32.shr_u
                                  i32.const 4
                                  i32.and
                                  local.tee 0
                                  i32.or
                                  local.get 1
                                  local.get 0
                                  i32.shr_u
                                  local.tee 1
                                  i32.const 1
                                  i32.shr_u
                                  i32.const 2
                                  i32.and
                                  local.tee 0
                                  i32.or
                                  local.get 1
                                  local.get 0
                                  i32.shr_u
                                  local.tee 1
                                  i32.const 1
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  local.tee 0
                                  i32.or
                                  local.get 1
                                  local.get 0
                                  i32.shr_u
                                  i32.add
                                  local.tee 4
                                  i32.const 3
                                  i32.shl
                                  local.tee 0
                                  i32.const 4916
                                  i32.add
                                  i32.load
                                  local.tee 3
                                  i32.load offset=8
                                  local.tee 1
                                  local.get 0
                                  i32.const 4908
                                  i32.add
                                  local.tee 0
                                  i32.eq
                                  if  ;; label = @16
                                    i32.const 4868
                                    i32.const -2
                                    local.get 4
                                    call 49
                                    local.get 7
                                    i32.and
                                    local.tee 7
                                    i32.store
                                    br 2 (;@14;)
                                  end
                                end
                                local.get 1
                                local.get 0
                                i32.store offset=12
                                local.get 0
                                local.get 1
                                i32.store offset=8
                              end
                              local.get 3
                              i32.const 8
                              i32.add
                              local.set 0
                              local.get 3
                              local.get 6
                              i32.const 3
                              i32.or
                              i32.store offset=4
                              local.get 3
                              local.get 6
                              i32.add
                              local.tee 2
                              local.get 4
                              i32.const 3
                              i32.shl
                              local.tee 1
                              local.get 6
                              i32.sub
                              local.tee 4
                              i32.const 1
                              i32.or
                              i32.store offset=4
                              local.get 1
                              local.get 3
                              i32.add
                              local.get 4
                              i32.store
                              local.get 10
                              if  ;; label = @14
                                local.get 10
                                i32.const 3
                                i32.shr_u
                                local.tee 1
                                i32.const 3
                                i32.shl
                                i32.const 4908
                                i32.add
                                local.set 5
                                i32.const 4888
                                i32.load
                                local.set 3
                                block (result i32)  ;; label = @15
                                  local.get 7
                                  i32.const 1
                                  local.get 1
                                  i32.shl
                                  local.tee 1
                                  i32.and
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 4868
                                    local.get 1
                                    local.get 7
                                    i32.or
                                    i32.store
                                    local.get 5
                                    br 1 (;@15;)
                                  end
                                  local.get 5
                                  i32.load offset=8
                                end
                                local.set 1
                                local.get 5
                                local.get 3
                                i32.store offset=8
                                local.get 1
                                local.get 3
                                i32.store offset=12
                                local.get 3
                                local.get 5
                                i32.store offset=12
                                local.get 3
                                local.get 1
                                i32.store offset=8
                              end
                              i32.const 4888
                              local.get 2
                              i32.store
                              i32.const 4876
                              local.get 4
                              i32.store
                              br 12 (;@1;)
                            end
                            i32.const 4872
                            i32.load
                            local.tee 9
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 9
                            i32.const 0
                            local.get 9
                            i32.sub
                            i32.and
                            i32.const 1
                            i32.sub
                            local.tee 0
                            i32.const 12
                            i32.shr_u
                            i32.const 16
                            i32.and
                            local.set 2
                            local.get 2
                            local.get 0
                            local.get 2
                            i32.shr_u
                            local.tee 1
                            i32.const 5
                            i32.shr_u
                            i32.const 8
                            i32.and
                            local.tee 0
                            i32.or
                            local.get 1
                            local.get 0
                            i32.shr_u
                            local.tee 1
                            i32.const 2
                            i32.shr_u
                            i32.const 4
                            i32.and
                            local.tee 0
                            i32.or
                            local.get 1
                            local.get 0
                            i32.shr_u
                            local.tee 1
                            i32.const 1
                            i32.shr_u
                            i32.const 2
                            i32.and
                            local.tee 0
                            i32.or
                            local.get 1
                            local.get 0
                            i32.shr_u
                            local.tee 1
                            i32.const 1
                            i32.shr_u
                            i32.const 1
                            i32.and
                            local.tee 0
                            i32.or
                            local.get 1
                            local.get 0
                            i32.shr_u
                            i32.add
                            i32.const 2
                            i32.shl
                            i32.const 5172
                            i32.add
                            i32.load
                            local.tee 1
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get 6
                            i32.sub
                            local.set 4
                            local.get 1
                            local.set 2
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=16
                                local.tee 0
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 20
                                  i32.add
                                  i32.load
                                  local.tee 0
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                local.get 0
                                i32.load offset=4
                                i32.const -8
                                i32.and
                                local.get 6
                                i32.sub
                                local.tee 2
                                local.get 4
                                local.get 2
                                local.get 4
                                i32.lt_u
                                local.tee 2
                                select
                                local.set 4
                                local.get 0
                                local.get 1
                                local.get 2
                                select
                                local.set 1
                                local.get 0
                                local.set 2
                                br 1 (;@13;)
                              end
                            end
                            local.get 1
                            i32.load offset=24
                            local.set 8
                            local.get 1
                            local.get 1
                            i32.load offset=12
                            local.tee 3
                            i32.ne
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=8
                              local.tee 0
                              drop
                              i32.const 4884
                              i32.load
                              drop
                              local.get 0
                              local.get 3
                              i32.store offset=12
                              local.get 3
                              local.get 0
                              i32.store offset=8
                              br 11 (;@2;)
                            end
                            local.get 1
                            i32.const 20
                            i32.add
                            local.tee 2
                            i32.load
                            local.tee 0
                            if (result i32)  ;; label = @13
                              local.get 2
                            else
                              local.get 1
                              i32.load offset=16
                              local.tee 0
                              i32.eqz
                              br_if 3 (;@10;)
                              local.get 1
                              i32.const 16
                              i32.add
                            end
                            local.set 2
                            loop  ;; label = @13
                              local.get 2
                              local.set 5
                              local.get 0
                              local.tee 3
                              i32.const 20
                              i32.add
                              local.tee 2
                              i32.load
                              local.tee 0
                              br_if 0 (;@13;)
                              local.get 3
                              i32.const 16
                              i32.add
                              local.set 2
                              local.get 3
                              i32.load offset=16
                              local.tee 0
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            i32.const 0
                            i32.store
                            br 10 (;@2;)
                          end
                          i32.const -1
                          local.set 6
                          local.get 0
                          i32.const -65
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const 11
                          i32.add
                          local.tee 0
                          i32.const -8
                          i32.and
                          local.set 6
                          i32.const 4872
                          i32.load
                          local.tee 9
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 0
                          local.get 6
                          i32.sub
                          local.set 4
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  i32.const 0
                                  local.get 6
                                  i32.const 256
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  drop
                                  i32.const 31
                                  local.get 6
                                  i32.const 16777215
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 0
                                  i32.const 8
                                  i32.shr_u
                                  local.tee 0
                                  i32.const 1048320
                                  i32.add
                                  i32.const 16
                                  i32.shr_u
                                  i32.const 8
                                  i32.and
                                  local.set 2
                                  local.get 0
                                  local.get 2
                                  i32.shl
                                  local.tee 0
                                  i32.const 520192
                                  i32.add
                                  i32.const 16
                                  i32.shr_u
                                  i32.const 4
                                  i32.and
                                  local.set 1
                                  local.get 0
                                  local.get 1
                                  i32.shl
                                  local.tee 0
                                  local.get 0
                                  i32.const 245760
                                  i32.add
                                  i32.const 16
                                  i32.shr_u
                                  i32.const 2
                                  i32.and
                                  local.tee 0
                                  i32.shl
                                  i32.const 15
                                  i32.shr_u
                                  local.get 1
                                  local.get 2
                                  i32.or
                                  local.get 0
                                  i32.or
                                  i32.sub
                                  local.tee 0
                                  i32.const 1
                                  i32.shl
                                  local.get 6
                                  local.get 0
                                  i32.const 21
                                  i32.add
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  i32.or
                                  i32.const 28
                                  i32.add
                                end
                                local.tee 7
                                i32.const 2
                                i32.shl
                                i32.const 5172
                                i32.add
                                i32.load
                                local.tee 2
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 0
                                  br 1 (;@14;)
                                end
                                i32.const 0
                                local.set 0
                                local.get 6
                                i32.const 25
                                local.get 7
                                i32.const 1
                                i32.shr_u
                                i32.sub
                                i32.const 0
                                local.get 7
                                i32.const 31
                                i32.ne
                                select
                                i32.shl
                                local.set 1
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=4
                                    i32.const -8
                                    i32.and
                                    local.get 6
                                    i32.sub
                                    local.tee 5
                                    local.get 4
                                    i32.ge_u
                                    br_if 0 (;@16;)
                                    local.get 2
                                    local.set 3
                                    local.get 5
                                    local.tee 4
                                    br_if 0 (;@16;)
                                    i32.const 0
                                    local.set 4
                                    local.get 2
                                    local.set 0
                                    br 3 (;@13;)
                                  end
                                  local.get 0
                                  local.get 2
                                  i32.const 20
                                  i32.add
                                  i32.load
                                  local.tee 5
                                  local.get 5
                                  local.get 2
                                  local.get 1
                                  i32.const 29
                                  i32.shr_u
                                  i32.const 4
                                  i32.and
                                  i32.add
                                  i32.const 16
                                  i32.add
                                  i32.load
                                  local.tee 2
                                  i32.eq
                                  select
                                  local.get 0
                                  local.get 5
                                  select
                                  local.set 0
                                  local.get 1
                                  i32.const 1
                                  i32.shl
                                  local.set 1
                                  local.get 2
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              local.get 3
                              i32.or
                              if (result i32)  ;; label = @14
                                local.get 0
                              else
                                i32.const 0
                                local.set 3
                                i32.const 2
                                local.get 7
                                i32.shl
                                local.tee 0
                                i32.const 0
                                local.get 0
                                i32.sub
                                i32.or
                                local.get 9
                                i32.and
                                local.tee 0
                                i32.eqz
                                br_if 3 (;@11;)
                                local.get 0
                                i32.const 0
                                local.get 0
                                i32.sub
                                i32.and
                                i32.const 1
                                i32.sub
                                local.tee 0
                                i32.const 12
                                i32.shr_u
                                i32.const 16
                                i32.and
                                local.set 2
                                local.get 2
                                local.get 0
                                local.get 2
                                i32.shr_u
                                local.tee 1
                                i32.const 5
                                i32.shr_u
                                i32.const 8
                                i32.and
                                local.tee 0
                                i32.or
                                local.get 1
                                local.get 0
                                i32.shr_u
                                local.tee 1
                                i32.const 2
                                i32.shr_u
                                i32.const 4
                                i32.and
                                local.tee 0
                                i32.or
                                local.get 1
                                local.get 0
                                i32.shr_u
                                local.tee 1
                                i32.const 1
                                i32.shr_u
                                i32.const 2
                                i32.and
                                local.tee 0
                                i32.or
                                local.get 1
                                local.get 0
                                i32.shr_u
                                local.tee 1
                                i32.const 1
                                i32.shr_u
                                i32.const 1
                                i32.and
                                local.tee 0
                                i32.or
                                local.get 1
                                local.get 0
                                i32.shr_u
                                i32.add
                                i32.const 2
                                i32.shl
                                i32.const 5172
                                i32.add
                                i32.load
                              end
                              local.tee 0
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get 6
                              i32.sub
                              local.tee 1
                              local.get 4
                              i32.lt_u
                              local.set 2
                              local.get 1
                              local.get 4
                              local.get 2
                              select
                              local.set 4
                              local.get 0
                              local.get 3
                              local.get 2
                              select
                              local.set 3
                              local.get 0
                              i32.load offset=16
                              local.tee 1
                              if (result i32)  ;; label = @14
                                local.get 1
                              else
                                local.get 0
                                i32.const 20
                                i32.add
                                i32.load
                              end
                              local.tee 0
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 4876
                          i32.load
                          local.get 6
                          i32.sub
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=24
                          local.set 7
                          local.get 3
                          local.get 3
                          i32.load offset=12
                          local.tee 1
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=8
                            local.tee 0
                            drop
                            i32.const 4884
                            i32.load
                            drop
                            local.get 0
                            local.get 1
                            i32.store offset=12
                            local.get 1
                            local.get 0
                            i32.store offset=8
                            br 9 (;@3;)
                          end
                          local.get 3
                          i32.const 20
                          i32.add
                          local.tee 2
                          i32.load
                          local.tee 0
                          if (result i32)  ;; label = @12
                            local.get 2
                          else
                            local.get 3
                            i32.load offset=16
                            local.tee 0
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 3
                            i32.const 16
                            i32.add
                          end
                          local.set 2
                          loop  ;; label = @12
                            local.get 2
                            local.set 5
                            local.get 0
                            local.tee 1
                            i32.const 20
                            i32.add
                            local.tee 2
                            i32.load
                            local.tee 0
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 16
                            i32.add
                            local.set 2
                            local.get 1
                            i32.load offset=16
                            local.tee 0
                            br_if 0 (;@12;)
                          end
                          local.get 5
                          i32.const 0
                          i32.store
                          br 8 (;@3;)
                        end
                        local.get 6
                        i32.const 4876
                        i32.load
                        local.tee 2
                        i32.le_u
                        if  ;; label = @11
                          i32.const 4888
                          i32.load
                          local.set 4
                          block  ;; label = @12
                            local.get 2
                            local.get 6
                            i32.sub
                            local.tee 1
                            i32.const 16
                            i32.ge_u
                            if  ;; label = @13
                              i32.const 4876
                              local.get 1
                              i32.store
                              i32.const 4888
                              local.get 4
                              local.get 6
                              i32.add
                              local.tee 0
                              i32.store
                              local.get 0
                              local.get 1
                              i32.const 1
                              i32.or
                              i32.store offset=4
                              local.get 2
                              local.get 4
                              i32.add
                              local.get 1
                              i32.store
                              local.get 4
                              local.get 6
                              i32.const 3
                              i32.or
                              i32.store offset=4
                              br 1 (;@12;)
                            end
                            i32.const 4888
                            i32.const 0
                            i32.store
                            i32.const 4876
                            i32.const 0
                            i32.store
                            local.get 4
                            local.get 2
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get 2
                            local.get 4
                            i32.add
                            i32.const 4
                            i32.add
                            local.tee 0
                            local.get 0
                            i32.load
                            i32.const 1
                            i32.or
                            i32.store
                          end
                          local.get 4
                          i32.const 8
                          i32.add
                          local.set 0
                          br 10 (;@1;)
                        end
                        local.get 6
                        i32.const 4880
                        i32.load
                        local.tee 8
                        i32.lt_u
                        if  ;; label = @11
                          i32.const 4880
                          local.get 8
                          local.get 6
                          i32.sub
                          local.tee 1
                          i32.store
                          i32.const 4892
                          i32.const 4892
                          i32.load
                          local.tee 2
                          local.get 6
                          i32.add
                          local.tee 0
                          i32.store
                          local.get 0
                          local.get 1
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          local.get 2
                          local.get 6
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get 2
                          i32.const 8
                          i32.add
                          local.set 0
                          br 10 (;@1;)
                        end
                        i32.const 0
                        local.set 0
                        local.get 6
                        i32.const 47
                        i32.add
                        local.tee 9
                        block (result i32)  ;; label = @11
                          i32.const 5340
                          i32.load
                          if  ;; label = @12
                            i32.const 5348
                            i32.load
                            br 1 (;@11;)
                          end
                          i32.const 5352
                          i32.const -1
                          i32.store
                          i32.const 5356
                          i32.const -1
                          i32.store
                          i32.const 5344
                          i32.const 4096
                          i32.store
                          i32.const 5348
                          i32.const 4096
                          i32.store
                          i32.const 5340
                          local.get 11
                          i32.const 12
                          i32.add
                          i32.const -16
                          i32.and
                          i32.const 1431655768
                          i32.xor
                          i32.store
                          i32.const 5360
                          i32.const 0
                          i32.store
                          i32.const 5312
                          i32.const 0
                          i32.store
                          i32.const 4096
                        end
                        local.tee 1
                        i32.add
                        local.tee 7
                        i32.const 0
                        local.get 1
                        i32.sub
                        local.tee 5
                        i32.and
                        local.tee 2
                        local.get 6
                        i32.le_u
                        br_if 9 (;@1;)
                        i32.const 5308
                        i32.load
                        local.tee 3
                        if  ;; label = @11
                          i32.const 5300
                          i32.load
                          local.tee 4
                          local.get 2
                          i32.add
                          local.tee 1
                          local.get 4
                          i32.le_u
                          br_if 10 (;@1;)
                          local.get 1
                          local.get 3
                          i32.gt_u
                          br_if 10 (;@1;)
                        end
                        i32.const 5312
                        i32.load8_u
                        i32.const 4
                        i32.and
                        br_if 4 (;@6;)
                        block  ;; label = @11
                          block  ;; label = @12
                            i32.const 4892
                            i32.load
                            local.tee 4
                            if  ;; label = @13
                              i32.const 5316
                              local.set 0
                              loop  ;; label = @14
                                local.get 4
                                local.get 0
                                i32.load
                                local.tee 1
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 1
                                  local.get 0
                                  i32.load offset=4
                                  i32.add
                                  local.get 4
                                  i32.gt_u
                                  br_if 3 (;@12;)
                                end
                                local.get 0
                                i32.load offset=8
                                local.tee 0
                                br_if 0 (;@14;)
                              end
                            end
                            i32.const 0
                            call 39
                            local.tee 1
                            i32.const -1
                            i32.eq
                            br_if 5 (;@7;)
                            local.get 2
                            local.set 7
                            i32.const 5344
                            i32.load
                            local.tee 4
                            i32.const 1
                            i32.sub
                            local.tee 0
                            local.get 1
                            i32.and
                            if (result i32)  ;; label = @13
                              local.get 2
                              local.get 1
                              i32.sub
                              local.get 0
                              local.get 1
                              i32.add
                              i32.const 0
                              local.get 4
                              i32.sub
                              i32.and
                              i32.add
                            else
                              local.get 7
                            end
                            local.tee 7
                            local.get 6
                            i32.le_u
                            br_if 5 (;@7;)
                            local.get 7
                            i32.const 2147483646
                            i32.gt_u
                            br_if 5 (;@7;)
                            i32.const 5308
                            i32.load
                            local.tee 3
                            if  ;; label = @13
                              i32.const 5300
                              i32.load
                              local.tee 4
                              local.get 7
                              i32.add
                              local.tee 0
                              local.get 4
                              i32.le_u
                              br_if 6 (;@7;)
                              local.get 0
                              local.get 3
                              i32.gt_u
                              br_if 6 (;@7;)
                            end
                            local.get 7
                            call 39
                            local.tee 0
                            local.get 1
                            i32.ne
                            br_if 1 (;@11;)
                            br 7 (;@5;)
                          end
                          local.get 7
                          local.get 8
                          i32.sub
                          local.get 5
                          i32.and
                          local.tee 7
                          i32.const 2147483646
                          i32.gt_u
                          br_if 4 (;@7;)
                          local.get 7
                          call 39
                          local.tee 1
                          local.get 0
                          i32.load
                          local.get 0
                          i32.load offset=4
                          i32.add
                          i32.eq
                          br_if 3 (;@8;)
                          local.get 1
                          local.set 0
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.const -1
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 48
                          i32.add
                          local.get 7
                          i32.le_u
                          br_if 0 (;@11;)
                          i32.const 5348
                          i32.load
                          local.tee 1
                          local.get 9
                          local.get 7
                          i32.sub
                          i32.add
                          i32.const 0
                          local.get 1
                          i32.sub
                          i32.and
                          local.tee 1
                          i32.const 2147483646
                          i32.gt_u
                          if  ;; label = @12
                            local.get 0
                            local.set 1
                            br 7 (;@5;)
                          end
                          local.get 1
                          call 39
                          i32.const -1
                          i32.ne
                          if  ;; label = @12
                            local.get 1
                            local.get 7
                            i32.add
                            local.set 7
                            local.get 0
                            local.set 1
                            br 7 (;@5;)
                          end
                          i32.const 0
                          local.get 7
                          i32.sub
                          call 39
                          drop
                          br 4 (;@7;)
                        end
                        local.get 0
                        local.tee 1
                        i32.const -1
                        i32.ne
                        br_if 5 (;@5;)
                        br 3 (;@7;)
                      end
                      i32.const 0
                      local.set 3
                      br 7 (;@2;)
                    end
                    i32.const 0
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 1
                  i32.const -1
                  i32.ne
                  br_if 2 (;@5;)
                end
                i32.const 5312
                i32.const 5312
                i32.load
                i32.const 4
                i32.or
                i32.store
              end
              local.get 2
              i32.const 2147483646
              i32.gt_u
              br_if 1 (;@4;)
              local.get 2
              call 39
              local.set 1
              i32.const 0
              call 39
              local.set 0
              local.get 1
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 0
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.le_u
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.sub
              local.tee 7
              local.get 6
              i32.const 40
              i32.add
              i32.le_u
              br_if 1 (;@4;)
            end
            i32.const 5300
            i32.const 5300
            i32.load
            local.get 7
            i32.add
            local.tee 0
            i32.store
            i32.const 5304
            i32.load
            local.get 0
            i32.lt_u
            if  ;; label = @5
              i32.const 5304
              local.get 0
              i32.store
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  i32.const 4892
                  i32.load
                  local.tee 5
                  if  ;; label = @8
                    i32.const 5316
                    local.set 0
                    loop  ;; label = @9
                      local.get 1
                      local.get 0
                      i32.load
                      local.tee 4
                      local.get 0
                      i32.load offset=4
                      local.tee 2
                      i32.add
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 0
                      i32.load offset=8
                      local.tee 0
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  i32.const 4884
                  i32.load
                  local.tee 0
                  i32.const 0
                  local.get 0
                  local.get 1
                  i32.le_u
                  select
                  i32.eqz
                  if  ;; label = @8
                    i32.const 4884
                    local.get 1
                    i32.store
                  end
                  i32.const 0
                  local.set 0
                  i32.const 5320
                  local.get 7
                  i32.store
                  i32.const 5316
                  local.get 1
                  i32.store
                  i32.const 4900
                  i32.const -1
                  i32.store
                  i32.const 4904
                  i32.const 5340
                  i32.load
                  i32.store
                  i32.const 5328
                  i32.const 0
                  i32.store
                  loop  ;; label = @8
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.tee 4
                    i32.const 4908
                    i32.add
                    local.set 2
                    local.get 4
                    i32.const 4916
                    i32.add
                    local.get 2
                    i32.store
                    local.get 4
                    i32.const 4920
                    i32.add
                    local.get 2
                    i32.store
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    i32.const 32
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  i32.const 4892
                  local.get 1
                  i32.const -8
                  local.get 1
                  i32.sub
                  i32.const 7
                  i32.and
                  i32.const 0
                  local.get 1
                  i32.const 8
                  i32.add
                  i32.const 7
                  i32.and
                  select
                  local.tee 0
                  i32.add
                  local.tee 2
                  i32.store
                  i32.const 4880
                  local.get 7
                  local.get 0
                  i32.sub
                  i32.const 40
                  i32.sub
                  local.tee 0
                  i32.store
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 1
                  local.get 7
                  i32.add
                  i32.const 36
                  i32.sub
                  i32.const 40
                  i32.store
                  i32.const 4896
                  i32.const 5356
                  i32.load
                  i32.store
                  br 2 (;@5;)
                end
                local.get 0
                i32.load8_u offset=12
                i32.const 8
                i32.and
                br_if 0 (;@6;)
                local.get 4
                local.get 5
                i32.gt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 5
                i32.le_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                local.get 7
                i32.add
                i32.store offset=4
                i32.const 4892
                local.get 5
                i32.const -8
                local.get 5
                i32.sub
                i32.const 7
                i32.and
                i32.const 0
                local.get 5
                i32.const 8
                i32.add
                i32.const 7
                i32.and
                select
                local.tee 0
                i32.add
                local.tee 2
                i32.store
                i32.const 4880
                i32.const 4880
                i32.load
                local.get 7
                i32.add
                local.tee 1
                local.get 0
                i32.sub
                local.tee 0
                i32.store
                local.get 2
                local.get 0
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 1
                local.get 5
                i32.add
                i32.const 4
                i32.add
                i32.const 40
                i32.store
                i32.const 4896
                i32.const 5356
                i32.load
                i32.store
                br 1 (;@5;)
              end
              i32.const 4884
              i32.load
              local.get 1
              i32.gt_u
              if  ;; label = @6
                i32.const 4884
                local.get 1
                i32.store
              end
              local.get 1
              local.get 7
              i32.add
              local.set 3
              i32.const 5316
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 3
                            local.get 0
                            i32.load
                            i32.ne
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=8
                              local.tee 0
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                          end
                          local.get 0
                          i32.load8_u offset=12
                          i32.const 8
                          i32.and
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        i32.const 5316
                        local.set 0
                        loop  ;; label = @11
                          local.get 5
                          local.get 0
                          i32.load
                          local.tee 2
                          i32.ge_u
                          if  ;; label = @12
                            local.get 2
                            local.get 0
                            i32.load offset=4
                            i32.add
                            local.tee 4
                            local.get 5
                            i32.gt_u
                            br_if 3 (;@9;)
                          end
                          local.get 0
                          i32.load offset=8
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 0
                      local.get 1
                      i32.store
                      local.get 0
                      local.get 0
                      i32.load offset=4
                      local.get 7
                      i32.add
                      i32.store offset=4
                      local.get 1
                      i32.const -8
                      local.get 1
                      i32.sub
                      i32.const 7
                      i32.and
                      i32.const 0
                      local.get 1
                      i32.const 8
                      i32.add
                      i32.const 7
                      i32.and
                      select
                      i32.add
                      local.tee 9
                      local.get 6
                      i32.const 3
                      i32.or
                      i32.store offset=4
                      local.get 3
                      i32.const -8
                      local.get 3
                      i32.sub
                      i32.const 7
                      i32.and
                      i32.const 0
                      local.get 3
                      i32.const 8
                      i32.add
                      i32.const 7
                      i32.and
                      select
                      i32.add
                      local.tee 3
                      local.get 6
                      local.get 9
                      i32.add
                      local.tee 8
                      i32.sub
                      local.set 2
                      local.get 3
                      local.get 5
                      i32.eq
                      if  ;; label = @10
                        i32.const 4892
                        local.get 8
                        i32.store
                        i32.const 4880
                        i32.const 4880
                        i32.load
                        local.get 2
                        i32.add
                        local.tee 0
                        i32.store
                        local.get 8
                        local.get 0
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        br 3 (;@7;)
                      end
                      local.get 3
                      i32.const 4888
                      i32.load
                      i32.eq
                      if  ;; label = @10
                        i32.const 4888
                        local.get 8
                        i32.store
                        i32.const 4876
                        i32.const 4876
                        i32.load
                        local.get 2
                        i32.add
                        local.tee 0
                        i32.store
                        local.get 8
                        local.get 0
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get 0
                        local.get 8
                        i32.add
                        local.get 0
                        i32.store
                        br 3 (;@7;)
                      end
                      local.get 3
                      i32.load offset=4
                      local.tee 0
                      i32.const 3
                      i32.and
                      i32.const 1
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.const -8
                        i32.and
                        local.set 7
                        block  ;; label = @11
                          local.get 0
                          i32.const 255
                          i32.le_u
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=8
                            local.tee 4
                            drop
                            local.get 0
                            i32.const 3
                            i32.shr_u
                            local.tee 0
                            i32.const 3
                            i32.shl
                            i32.const 4908
                            i32.add
                            drop
                            local.get 4
                            local.get 3
                            i32.load offset=12
                            local.tee 1
                            i32.eq
                            if  ;; label = @13
                              i32.const 4868
                              i32.const 4868
                              i32.load
                              i32.const -2
                              local.get 0
                              call 49
                              i32.and
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 4
                            local.get 1
                            i32.store offset=12
                            local.get 1
                            local.get 4
                            i32.store offset=8
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.load offset=24
                          local.set 6
                          block  ;; label = @12
                            local.get 3
                            local.get 3
                            i32.load offset=12
                            local.tee 1
                            i32.ne
                            if  ;; label = @13
                              local.get 3
                              i32.load offset=8
                              local.tee 0
                              local.get 1
                              i32.store offset=12
                              local.get 1
                              local.get 0
                              i32.store offset=8
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 3
                              i32.const 20
                              i32.add
                              local.tee 0
                              i32.load
                              local.tee 4
                              br_if 0 (;@13;)
                              local.get 3
                              i32.const 16
                              i32.add
                              local.tee 0
                              i32.load
                              local.tee 4
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 1
                              br 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 0
                              local.set 5
                              local.get 4
                              local.tee 1
                              i32.const 20
                              i32.add
                              local.tee 0
                              i32.load
                              local.tee 4
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const 16
                              i32.add
                              local.set 0
                              local.get 1
                              i32.load offset=16
                              local.tee 4
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            i32.const 0
                            i32.store
                          end
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 3
                            local.get 3
                            i32.load offset=28
                            local.tee 4
                            i32.const 2
                            i32.shl
                            i32.const 5172
                            i32.add
                            local.tee 0
                            i32.load
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.store
                              local.get 1
                              br_if 1 (;@12;)
                              i32.const 4872
                              i32.const 4872
                              i32.load
                              i32.const -2
                              local.get 4
                              call 49
                              i32.and
                              i32.store
                              br 2 (;@11;)
                            end
                            local.get 6
                            i32.const 16
                            i32.const 20
                            local.get 6
                            i32.load offset=16
                            local.get 3
                            i32.eq
                            select
                            i32.add
                            local.get 1
                            i32.store
                            local.get 1
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 1
                          local.get 6
                          i32.store offset=24
                          local.get 3
                          i32.load offset=16
                          local.tee 0
                          if  ;; label = @12
                            local.get 1
                            local.get 0
                            i32.store offset=16
                            local.get 0
                            local.get 1
                            i32.store offset=24
                          end
                          local.get 3
                          i32.load offset=20
                          local.tee 0
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const 20
                          i32.add
                          local.get 0
                          i32.store
                          local.get 0
                          local.get 1
                          i32.store offset=24
                        end
                        local.get 3
                        local.get 7
                        i32.add
                        local.set 3
                        local.get 2
                        local.get 7
                        i32.add
                      else
                        local.get 2
                      end
                      local.set 2
                      local.get 3
                      local.get 3
                      i32.load offset=4
                      i32.const -2
                      i32.and
                      i32.store offset=4
                      local.get 8
                      local.get 2
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 2
                      local.get 8
                      i32.add
                      local.get 2
                      i32.store
                      local.get 2
                      i32.const 255
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        i32.const 3
                        i32.shr_u
                        local.tee 0
                        i32.const 3
                        i32.shl
                        i32.const 4908
                        i32.add
                        local.set 2
                        block (result i32)  ;; label = @11
                          i32.const 4868
                          i32.load
                          local.tee 1
                          i32.const 1
                          local.get 0
                          i32.shl
                          local.tee 0
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            i32.const 4868
                            local.get 0
                            local.get 1
                            i32.or
                            i32.store
                            local.get 2
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=8
                        end
                        local.set 0
                        local.get 2
                        local.get 8
                        i32.store offset=8
                        local.get 0
                        local.get 8
                        i32.store offset=12
                        local.get 8
                        local.get 2
                        i32.store offset=12
                        local.get 8
                        local.get 0
                        i32.store offset=8
                        br 3 (;@7;)
                      end
                      i32.const 31
                      local.set 0
                      local.get 8
                      local.get 2
                      i32.const 16777215
                      i32.le_u
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.const 8
                        i32.shr_u
                        local.tee 0
                        i32.const 1048320
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.const 8
                        i32.and
                        local.set 4
                        local.get 0
                        local.get 4
                        i32.shl
                        local.tee 0
                        i32.const 520192
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.const 4
                        i32.and
                        local.set 1
                        local.get 0
                        local.get 1
                        i32.shl
                        local.tee 0
                        local.get 0
                        i32.const 245760
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.const 2
                        i32.and
                        local.tee 0
                        i32.shl
                        i32.const 15
                        i32.shr_u
                        local.get 1
                        local.get 4
                        i32.or
                        local.get 0
                        i32.or
                        i32.sub
                        local.tee 0
                        i32.const 1
                        i32.shl
                        local.get 2
                        local.get 0
                        i32.const 21
                        i32.add
                        i32.shr_u
                        i32.const 1
                        i32.and
                        i32.or
                        i32.const 28
                        i32.add
                      else
                        local.get 0
                      end
                      local.tee 0
                      i32.store offset=28
                      local.get 8
                      i32.const 0
                      i32.store offset=16
                      local.get 8
                      i32.const 0
                      i32.store offset=20
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.const 5172
                      i32.add
                      local.set 3
                      block  ;; label = @10
                        i32.const 4872
                        i32.load
                        local.tee 4
                        i32.const 1
                        local.get 0
                        i32.shl
                        local.tee 1
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 4872
                          local.get 1
                          local.get 4
                          i32.or
                          i32.store
                          local.get 3
                          local.get 8
                          i32.store
                          local.get 8
                          local.get 3
                          i32.store offset=24
                          br 1 (;@10;)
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
                        local.get 3
                        i32.load
                        local.set 1
                        loop  ;; label = @11
                          local.get 1
                          local.tee 4
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get 2
                          i32.eq
                          br_if 3 (;@8;)
                          local.get 0
                          i32.const 29
                          i32.shr_u
                          local.set 1
                          local.get 0
                          i32.const 1
                          i32.shl
                          local.set 0
                          local.get 4
                          local.get 1
                          i32.const 4
                          i32.and
                          i32.add
                          i32.const 16
                          i32.add
                          local.tee 3
                          i32.load
                          local.tee 1
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        local.get 8
                        i32.store
                        local.get 8
                        local.get 4
                        i32.store offset=24
                      end
                      local.get 8
                      local.get 8
                      i32.store offset=12
                      local.get 8
                      local.get 8
                      i32.store offset=8
                      br 2 (;@7;)
                    end
                    i32.const 4892
                    local.get 1
                    i32.const -8
                    local.get 1
                    i32.sub
                    i32.const 7
                    i32.and
                    i32.const 0
                    local.get 1
                    i32.const 8
                    i32.add
                    i32.const 7
                    i32.and
                    select
                    local.tee 0
                    i32.add
                    local.tee 2
                    i32.store
                    i32.const 4880
                    local.get 7
                    local.get 0
                    i32.sub
                    i32.const 40
                    i32.sub
                    local.tee 0
                    i32.store
                    local.get 2
                    local.get 0
                    i32.const 1
                    i32.or
                    i32.store offset=4
                    local.get 3
                    i32.const 36
                    i32.sub
                    i32.const 40
                    i32.store
                    i32.const 4896
                    i32.const 5356
                    i32.load
                    i32.store
                    local.get 5
                    local.get 4
                    i32.const 39
                    local.get 4
                    i32.sub
                    i32.const 7
                    i32.and
                    i32.const 0
                    local.get 4
                    i32.const 39
                    i32.sub
                    i32.const 7
                    i32.and
                    select
                    i32.add
                    i32.const 47
                    i32.sub
                    local.tee 0
                    local.get 0
                    local.get 5
                    i32.const 16
                    i32.add
                    i32.lt_u
                    select
                    local.tee 2
                    i32.const 27
                    i32.store offset=4
                    i32.const 5324
                    i32.load
                    local.set 8
                    local.get 2
                    i32.const 16
                    i32.add
                    local.tee 3
                    i32.const 5328
                    i32.load
                    local.set 0
                    local.get 8
                    i32.store
                    local.get 3
                    local.get 0
                    i32.store offset=4
                    i32.const 5316
                    i32.load
                    local.set 0
                    local.get 2
                    i32.const 5320
                    i32.load
                    local.set 3
                    local.get 0
                    i32.store offset=8
                    local.get 2
                    local.get 3
                    i32.store offset=12
                    i32.const 5324
                    local.get 2
                    i32.const 8
                    i32.add
                    i32.store
                    i32.const 5320
                    local.get 7
                    i32.store
                    i32.const 5316
                    local.get 1
                    i32.store
                    i32.const 5328
                    i32.const 0
                    i32.store
                    local.get 2
                    i32.const 24
                    i32.add
                    local.set 0
                    loop  ;; label = @9
                      local.get 0
                      i32.const 7
                      i32.store offset=4
                      local.get 0
                      i32.const 8
                      i32.add
                      local.set 1
                      local.get 0
                      i32.const 4
                      i32.add
                      local.set 0
                      local.get 1
                      local.get 4
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.get 5
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 2
                    local.get 2
                    i32.load offset=4
                    i32.const -2
                    i32.and
                    i32.store offset=4
                    local.get 5
                    local.get 2
                    local.get 5
                    i32.sub
                    local.tee 3
                    i32.const 1
                    i32.or
                    i32.store offset=4
                    local.get 2
                    local.get 3
                    i32.store
                    local.get 3
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 3
                      i32.shr_u
                      local.tee 0
                      i32.const 3
                      i32.shl
                      i32.const 4908
                      i32.add
                      local.set 2
                      block (result i32)  ;; label = @10
                        i32.const 4868
                        i32.load
                        local.tee 1
                        i32.const 1
                        local.get 0
                        i32.shl
                        local.tee 0
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 4868
                          local.get 0
                          local.get 1
                          i32.or
                          i32.store
                          local.get 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.load offset=8
                      end
                      local.set 0
                      local.get 2
                      local.get 5
                      i32.store offset=8
                      local.get 0
                      local.get 5
                      i32.store offset=12
                      local.get 5
                      local.get 2
                      i32.store offset=12
                      local.get 5
                      local.get 0
                      i32.store offset=8
                      br 4 (;@5;)
                    end
                    i32.const 31
                    local.set 0
                    local.get 5
                    i32.const 0
                    i32.store offset=16
                    local.get 5
                    i32.const 0
                    i32.store offset=20
                    local.get 5
                    i32.const 28
                    i32.add
                    local.get 3
                    i32.const 16777215
                    i32.le_u
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.const 8
                      i32.shr_u
                      local.tee 0
                      i32.const 1048320
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 8
                      i32.and
                      local.set 2
                      local.get 0
                      local.get 2
                      i32.shl
                      local.tee 0
                      i32.const 520192
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 4
                      i32.and
                      local.set 1
                      local.get 0
                      local.get 1
                      i32.shl
                      local.tee 0
                      local.get 0
                      i32.const 245760
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 2
                      i32.and
                      local.tee 0
                      i32.shl
                      i32.const 15
                      i32.shr_u
                      local.get 1
                      local.get 2
                      i32.or
                      local.get 0
                      i32.or
                      i32.sub
                      local.tee 0
                      i32.const 1
                      i32.shl
                      local.get 3
                      local.get 0
                      i32.const 21
                      i32.add
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.or
                      i32.const 28
                      i32.add
                    else
                      local.get 0
                    end
                    local.tee 0
                    i32.store
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.const 5172
                    i32.add
                    local.set 4
                    block  ;; label = @9
                      i32.const 4872
                      i32.load
                      local.tee 2
                      i32.const 1
                      local.get 0
                      i32.shl
                      local.tee 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 4872
                        local.get 1
                        local.get 2
                        i32.or
                        i32.store
                        local.get 4
                        local.get 5
                        i32.store
                        local.get 5
                        i32.const 24
                        i32.add
                        local.get 4
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 3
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
                      local.get 4
                      i32.load
                      local.set 1
                      loop  ;; label = @10
                        local.get 1
                        local.tee 2
                        i32.load offset=4
                        i32.const -8
                        i32.and
                        local.get 3
                        i32.eq
                        br_if 4 (;@6;)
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
                        i32.const 16
                        i32.add
                        local.tee 4
                        i32.load
                        local.tee 1
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      local.get 5
                      i32.store
                      local.get 5
                      i32.const 24
                      i32.add
                      local.get 2
                      i32.store
                    end
                    local.get 5
                    local.get 5
                    i32.store offset=12
                    local.get 5
                    local.get 5
                    i32.store offset=8
                    br 3 (;@5;)
                  end
                  local.get 4
                  i32.load offset=8
                  local.tee 0
                  local.get 8
                  i32.store offset=12
                  local.get 4
                  local.get 8
                  i32.store offset=8
                  local.get 8
                  i32.const 0
                  i32.store offset=24
                  local.get 8
                  local.get 4
                  i32.store offset=12
                  local.get 8
                  local.get 0
                  i32.store offset=8
                end
                local.get 9
                i32.const 8
                i32.add
                local.set 0
                br 5 (;@1;)
              end
              local.get 2
              i32.load offset=8
              local.tee 0
              local.get 5
              i32.store offset=12
              local.get 2
              local.get 5
              i32.store offset=8
              local.get 5
              i32.const 24
              i32.add
              i32.const 0
              i32.store
              local.get 5
              local.get 2
              i32.store offset=12
              local.get 5
              local.get 0
              i32.store offset=8
            end
            i32.const 4880
            i32.load
            local.tee 0
            local.get 6
            i32.le_u
            br_if 0 (;@4;)
            i32.const 4880
            local.get 0
            local.get 6
            i32.sub
            local.tee 1
            i32.store
            i32.const 4892
            i32.const 4892
            i32.load
            local.tee 2
            local.get 6
            i32.add
            local.tee 0
            i32.store
            local.get 0
            local.get 1
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 2
            local.get 6
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.set 0
            br 3 (;@1;)
          end
          i32.const 4864
          i32.const 48
          i32.store
          i32.const 0
          local.set 0
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 3
            i32.load offset=28
            local.tee 2
            i32.const 2
            i32.shl
            i32.const 5172
            i32.add
            local.tee 0
            i32.load
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.store
              local.get 1
              br_if 1 (;@4;)
              i32.const 4872
              i32.const -2
              local.get 2
              call 49
              local.get 9
              i32.and
              local.tee 9
              i32.store
              br 2 (;@3;)
            end
            local.get 7
            i32.const 16
            i32.const 20
            local.get 7
            i32.load offset=16
            local.get 3
            i32.eq
            select
            i32.add
            local.get 1
            i32.store
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 7
          i32.store offset=24
          local.get 3
          i32.load offset=16
          local.tee 0
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.store offset=16
            local.get 0
            local.get 1
            i32.store offset=24
          end
          local.get 3
          i32.const 20
          i32.add
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 20
          i32.add
          local.get 0
          i32.store
          local.get 0
          local.get 1
          i32.store offset=24
        end
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 6
            i32.add
            local.tee 0
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 0
            local.get 3
            i32.add
            i32.const 4
            i32.add
            local.tee 0
            local.get 0
            i32.load
            i32.const 1
            i32.or
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 6
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 3
          local.get 6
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
          local.get 4
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 4
            i32.const 3
            i32.shr_u
            local.tee 0
            i32.const 3
            i32.shl
            i32.const 4908
            i32.add
            local.set 2
            block (result i32)  ;; label = @5
              i32.const 4868
              i32.load
              local.tee 1
              i32.const 1
              local.get 0
              i32.shl
              local.tee 0
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 4868
                local.get 0
                local.get 1
                i32.or
                i32.store
                local.get 2
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
            end
            local.set 0
            local.get 2
            local.get 5
            i32.store offset=8
            local.get 0
            local.get 5
            i32.store offset=12
            local.get 5
            local.get 2
            i32.store offset=12
            local.get 5
            local.get 0
            i32.store offset=8
            br 1 (;@3;)
          end
          i32.const 31
          local.set 0
          local.get 5
          local.get 4
          i32.const 16777215
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 8
            i32.shr_u
            local.tee 0
            i32.const 1048320
            i32.add
            i32.const 16
            i32.shr_u
            i32.const 8
            i32.and
            local.set 2
            local.get 0
            local.get 2
            i32.shl
            local.tee 0
            i32.const 520192
            i32.add
            i32.const 16
            i32.shr_u
            i32.const 4
            i32.and
            local.set 1
            local.get 0
            local.get 1
            i32.shl
            local.tee 0
            local.get 0
            i32.const 245760
            i32.add
            i32.const 16
            i32.shr_u
            i32.const 2
            i32.and
            local.tee 0
            i32.shl
            i32.const 15
            i32.shr_u
            local.get 1
            local.get 2
            i32.or
            local.get 0
            i32.or
            i32.sub
            local.tee 0
            i32.const 1
            i32.shl
            local.get 4
            local.get 0
            i32.const 21
            i32.add
            i32.shr_u
            i32.const 1
            i32.and
            i32.or
            i32.const 28
            i32.add
          else
            local.get 0
          end
          local.tee 0
          i32.store offset=28
          local.get 5
          i32.const 0
          i32.store offset=16
          local.get 5
          i32.const 0
          i32.store offset=20
          local.get 0
          i32.const 2
          i32.shl
          i32.const 5172
          i32.add
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 1
              local.get 0
              i32.shl
              local.tee 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 4872
                local.get 2
                local.get 9
                i32.or
                i32.store
                local.get 1
                local.get 5
                i32.store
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
              local.set 6
              loop  ;; label = @6
                local.get 6
                local.tee 1
                i32.load offset=4
                i32.const -8
                i32.and
                local.get 4
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.const 29
                i32.shr_u
                local.set 2
                local.get 0
                i32.const 1
                i32.shl
                local.set 0
                local.get 1
                local.get 2
                i32.const 4
                i32.and
                i32.add
                i32.const 16
                i32.add
                local.tee 2
                i32.load
                local.tee 6
                br_if 0 (;@6;)
              end
              local.get 2
              local.get 5
              i32.store
            end
            local.get 5
            local.get 1
            i32.store offset=24
            local.get 5
            local.get 5
            i32.store offset=12
            local.get 5
            local.get 5
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          local.tee 0
          local.get 5
          i32.store offset=12
          local.get 1
          local.get 5
          i32.store offset=8
          local.get 5
          i32.const 0
          i32.store offset=24
          local.get 5
          local.get 1
          i32.store offset=12
          local.get 5
          local.get 0
          i32.store offset=8
        end
        local.get 3
        i32.const 8
        i32.add
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 2
          i32.const 2
          i32.shl
          i32.const 5172
          i32.add
          local.tee 0
          i32.load
          local.get 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store
            local.get 3
            br_if 1 (;@3;)
            i32.const 4872
            i32.const -2
            local.get 2
            call 49
            local.get 9
            i32.and
            i32.store
            br 2 (;@2;)
          end
          local.get 8
          i32.const 16
          i32.const 20
          local.get 8
          i32.load offset=16
          local.get 1
          i32.eq
          select
          i32.add
          local.get 3
          i32.store
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 8
        i32.store offset=24
        local.get 1
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.store offset=16
          local.get 0
          local.get 3
          i32.store offset=24
        end
        local.get 1
        i32.const 20
        i32.add
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 20
        i32.add
        local.get 0
        i32.store
        local.get 0
        local.get 3
        i32.store offset=24
      end
      block  ;; label = @2
        local.get 4
        i32.const 15
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 4
          local.get 6
          i32.add
          local.tee 0
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 0
          local.get 1
          i32.add
          i32.const 4
          i32.add
          local.tee 0
          local.get 0
          i32.load
          i32.const 1
          i32.or
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 6
        i32.const 3
        i32.or
        i32.store offset=4
        local.get 1
        local.get 6
        i32.add
        local.tee 2
        local.get 4
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 2
        local.get 4
        i32.add
        local.get 4
        i32.store
        local.get 10
        if  ;; label = @3
          local.get 10
          i32.const 3
          i32.shr_u
          local.tee 0
          i32.const 3
          i32.shl
          i32.const 4908
          i32.add
          local.set 5
          i32.const 4888
          i32.load
          local.set 3
          block (result i32)  ;; label = @4
            i32.const 1
            local.get 0
            i32.shl
            local.tee 0
            local.get 7
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 4868
              local.get 0
              local.get 7
              i32.or
              i32.store
              local.get 5
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=8
          end
          local.set 0
          local.get 5
          local.get 3
          i32.store offset=8
          local.get 0
          local.get 3
          i32.store offset=12
          local.get 3
          local.get 5
          i32.store offset=12
          local.get 3
          local.get 0
          i32.store offset=8
        end
        i32.const 4888
        local.get 2
        i32.store
        i32.const 4876
        local.get 4
        i32.store
      end
      local.get 1
      i32.const 8
      i32.add
      local.set 0
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    return)
  (func (;37;) (type 4) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.sub
      local.tee 3
      local.get 0
      i32.const 4
      i32.sub
      i32.load
      local.tee 1
      i32.const -8
      i32.and
      local.tee 0
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 3
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i32.load
        local.tee 1
        i32.sub
        local.tee 3
        i32.const 4884
        i32.load
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 3
        i32.const 4888
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 2
            drop
            local.get 1
            i32.const 3
            i32.shr_u
            local.tee 4
            i32.const 3
            i32.shl
            i32.const 4908
            i32.add
            drop
            local.get 2
            local.get 3
            i32.load offset=12
            local.tee 1
            i32.eq
            if  ;; label = @5
              i32.const 4868
              i32.const 4868
              i32.load
              i32.const -2
              local.get 4
              call 49
              i32.and
              i32.store
              br 3 (;@2;)
            end
            local.get 2
            local.get 1
            i32.store offset=12
            local.get 1
            local.get 2
            i32.store offset=8
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=24
          local.set 6
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=12
            local.tee 1
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.load offset=8
              local.tee 2
              local.get 1
              i32.store offset=12
              local.get 1
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 20
              i32.add
              local.tee 2
              i32.load
              local.tee 4
              br_if 0 (;@5;)
              local.get 3
              i32.const 16
              i32.add
              local.tee 2
              i32.load
              local.tee 4
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              local.set 7
              local.get 4
              local.tee 1
              i32.const 20
              i32.add
              local.tee 2
              i32.load
              local.tee 4
              br_if 0 (;@5;)
              local.get 1
              i32.const 16
              i32.add
              local.set 2
              local.get 1
              i32.load offset=16
              local.tee 4
              br_if 0 (;@5;)
            end
            local.get 7
            i32.const 0
            i32.store
          end
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=28
            local.tee 2
            i32.const 2
            i32.shl
            i32.const 5172
            i32.add
            local.tee 4
            i32.load
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 1
              i32.store
              local.get 1
              br_if 1 (;@4;)
              i32.const 4872
              i32.const 4872
              i32.load
              i32.const -2
              local.get 2
              call 49
              i32.and
              i32.store
              br 3 (;@2;)
            end
            local.get 6
            i32.const 16
            i32.const 20
            local.get 6
            i32.load offset=16
            local.get 3
            i32.eq
            select
            i32.add
            local.get 1
            i32.store
            local.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 1
          local.get 6
          i32.store offset=24
          local.get 3
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=16
            local.get 2
            local.get 1
            i32.store offset=24
          end
          local.get 3
          i32.load offset=20
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const 20
          i32.add
          local.get 2
          i32.store
          local.get 2
          local.get 1
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=4
        local.tee 1
        i32.const 3
        i32.and
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        i32.const 4876
        local.get 0
        i32.store
        local.get 5
        local.get 1
        i32.const -2
        i32.and
        i32.store offset=4
        local.get 3
        local.get 0
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 3
        i32.add
        local.get 0
        i32.store
        return
      end
      local.get 3
      local.get 5
      i32.ge_u
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 1
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 4892
          i32.load
          i32.eq
          if  ;; label = @4
            i32.const 4892
            local.get 3
            i32.store
            i32.const 4880
            i32.const 4880
            i32.load
            local.get 0
            i32.add
            local.tee 0
            i32.store
            local.get 3
            local.get 0
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 3
            i32.const 4888
            i32.load
            i32.ne
            br_if 3 (;@1;)
            i32.const 4876
            i32.const 0
            i32.store
            i32.const 4888
            i32.const 0
            i32.store
            return
          end
          local.get 5
          i32.const 4888
          i32.load
          i32.eq
          if  ;; label = @4
            i32.const 4888
            local.get 3
            i32.store
            i32.const 4876
            i32.const 4876
            i32.load
            local.get 0
            i32.add
            local.tee 0
            i32.store
            local.get 3
            local.get 0
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 0
            local.get 3
            i32.add
            local.get 0
            i32.store
            return
          end
          local.get 1
          i32.const -8
          i32.and
          local.get 0
          i32.add
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 5
              i32.load offset=8
              local.tee 2
              drop
              local.get 1
              i32.const 3
              i32.shr_u
              local.tee 4
              i32.const 3
              i32.shl
              i32.const 4908
              i32.add
              drop
              local.get 2
              local.get 5
              i32.load offset=12
              local.tee 1
              i32.eq
              if  ;; label = @6
                i32.const 4868
                i32.const 4868
                i32.load
                i32.const -2
                local.get 4
                call 49
                i32.and
                i32.store
                br 2 (;@4;)
              end
              local.get 2
              local.get 1
              i32.store offset=12
              local.get 1
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=24
            local.set 6
            block  ;; label = @5
              local.get 5
              local.get 5
              i32.load offset=12
              local.tee 1
              i32.ne
              if  ;; label = @6
                local.get 5
                i32.load offset=8
                local.tee 2
                drop
                i32.const 4884
                i32.load
                drop
                local.get 2
                local.get 1
                i32.store offset=12
                local.get 1
                local.get 2
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                i32.const 20
                i32.add
                local.tee 2
                i32.load
                local.tee 4
                br_if 0 (;@6;)
                local.get 5
                i32.const 16
                i32.add
                local.tee 2
                i32.load
                local.tee 4
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                local.set 7
                local.get 4
                local.tee 1
                i32.const 20
                i32.add
                local.tee 2
                i32.load
                local.tee 4
                br_if 0 (;@6;)
                local.get 1
                i32.const 16
                i32.add
                local.set 2
                local.get 1
                i32.load offset=16
                local.tee 4
                br_if 0 (;@6;)
              end
              local.get 7
              i32.const 0
              i32.store
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 5
              local.get 5
              i32.load offset=28
              local.tee 2
              i32.const 2
              i32.shl
              i32.const 5172
              i32.add
              local.tee 4
              i32.load
              i32.eq
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.store
                local.get 1
                br_if 1 (;@5;)
                i32.const 4872
                i32.const 4872
                i32.load
                i32.const -2
                local.get 2
                call 49
                i32.and
                i32.store
                br 2 (;@4;)
              end
              local.get 6
              i32.const 16
              i32.const 20
              local.get 6
              i32.load offset=16
              local.get 5
              i32.eq
              select
              i32.add
              local.get 1
              i32.store
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 6
            i32.store offset=24
            local.get 5
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.store offset=16
              local.get 2
              local.get 1
              i32.store offset=24
            end
            local.get 5
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 20
            i32.add
            local.get 2
            i32.store
            local.get 2
            local.get 1
            i32.store offset=24
          end
          local.get 3
          local.get 0
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 0
          local.get 3
          i32.add
          local.get 0
          i32.store
          local.get 3
          i32.const 4888
          i32.load
          i32.ne
          br_if 1 (;@2;)
          i32.const 4876
          local.get 0
          i32.store
          return
        end
        local.get 5
        local.get 1
        i32.const -2
        i32.and
        i32.store offset=4
        local.get 3
        local.get 0
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 3
        i32.add
        local.get 0
        i32.store
      end
      local.get 0
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.shr_u
        local.tee 1
        i32.const 3
        i32.shl
        i32.const 4908
        i32.add
        local.set 0
        block (result i32)  ;; label = @3
          i32.const 4868
          i32.load
          local.tee 2
          i32.const 1
          local.get 1
          i32.shl
          local.tee 1
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 4868
            local.get 1
            local.get 2
            i32.or
            i32.store
            local.get 0
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
        end
        local.set 2
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 2
        local.get 3
        i32.store offset=12
        local.get 3
        local.get 0
        i32.store offset=12
        local.get 3
        local.get 2
        i32.store offset=8
        return
      end
      i32.const 31
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i32.const 28
      i32.add
      local.get 0
      i32.const 16777215
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 8
        i32.shr_u
        local.tee 1
        local.get 1
        i32.const 1048320
        i32.add
        i32.const 16
        i32.shr_u
        i32.const 8
        i32.and
        local.tee 1
        i32.shl
        local.tee 2
        local.get 2
        i32.const 520192
        i32.add
        i32.const 16
        i32.shr_u
        i32.const 4
        i32.and
        local.tee 2
        i32.shl
        local.tee 4
        local.get 4
        i32.const 245760
        i32.add
        i32.const 16
        i32.shr_u
        i32.const 2
        i32.and
        local.tee 4
        i32.shl
        i32.const 15
        i32.shr_u
        local.get 1
        local.get 2
        i32.or
        local.get 4
        i32.or
        i32.sub
        local.tee 1
        i32.const 1
        i32.shl
        local.get 0
        local.get 1
        i32.const 21
        i32.add
        i32.shr_u
        i32.const 1
        i32.and
        i32.or
        i32.const 28
        i32.add
      else
        local.get 2
      end
      local.tee 2
      i32.store
      local.get 2
      i32.const 2
      i32.shl
      i32.const 5172
      i32.add
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 4872
            i32.load
            local.tee 4
            i32.const 1
            local.get 2
            i32.shl
            local.tee 7
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 4872
              local.get 4
              local.get 7
              i32.or
              i32.store
              local.get 1
              local.get 3
              i32.store
              local.get 3
              i32.const 24
              i32.add
              local.get 1
              i32.store
              br 1 (;@4;)
            end
            local.get 0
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
            local.get 1
            i32.load
            local.set 1
            loop  ;; label = @5
              local.get 1
              local.tee 4
              i32.load offset=4
              i32.const -8
              i32.and
              local.get 0
              i32.eq
              br_if 2 (;@3;)
              local.get 2
              i32.const 29
              i32.shr_u
              local.set 1
              local.get 2
              i32.const 1
              i32.shl
              local.set 2
              local.get 4
              local.get 1
              i32.const 4
              i32.and
              i32.add
              i32.const 16
              i32.add
              local.tee 7
              i32.load
              local.tee 1
              br_if 0 (;@5;)
            end
            local.get 7
            local.get 3
            i32.store
            local.get 3
            i32.const 24
            i32.add
            local.get 4
            i32.store
          end
          local.get 3
          local.get 3
          i32.store offset=12
          local.get 3
          local.get 3
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=8
        local.tee 0
        local.get 3
        i32.store offset=12
        local.get 4
        local.get 3
        i32.store offset=8
        local.get 3
        i32.const 24
        i32.add
        i32.const 0
        i32.store
        local.get 3
        local.get 4
        i32.store offset=12
        local.get 3
        local.get 0
        i32.store offset=8
      end
      i32.const 4900
      i32.const 4900
      i32.load
      i32.const 1
      i32.sub
      local.tee 0
      i32.const -1
      local.get 0
      select
      i32.store
    end)
  (func (;38;) (type 2) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        local.set 1
        local.get 1
        i32.const 30
        i32.shr_u
        local.set 3
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        local.set 2
        local.get 2
        local.get 0
        i32.const 4
        i32.or
        i32.const 65536
        i32.lt_u
        br_if 0 (;@2;)
        drop
        local.get 1
        local.set 0
        i32.const 0
        local.set 1
        local.get 3
        local.set 0
        i32.const -1
        local.get 2
        local.get 0
        select
      end
      local.tee 2
      call 36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.sub
      i32.load8_u
      i32.const 3
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 2
      call 35
      drop
    end
    local.get 0
    return)
  (func (;39;) (type 2) (param i32) (result i32)
    (local i32 i32)
    i32.const 756
    i32.load
    local.tee 1
    local.get 0
    i32.const 3
    i32.add
    i32.const -4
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
      br_if 0 (;@1;)
      local.get 0
      memory.size
      i32.const 16
      i32.shl
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 756
      local.get 0
      i32.store
      local.get 1
      return
    end
    i32.const 4864
    i32.const 48
    i32.store
    i32.const -1
    return)
  (func (;40;) (type 5) (result i32)
    global.get 0
    return)
  (func (;41;) (type 4) (param i32)
    local.get 0
    global.set 0)
  (func (;42;) (type 2) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (func (;43;) (type 2) (param i32) (result i32)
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
  (func (;44;) (type 2) (param i32) (result i32)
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
  (func (;45;) (type 3) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    local.tee 4
    i32.const 16
    i32.shr_u
    local.tee 8
    local.get 0
    local.tee 5
    i32.const 16
    i32.shr_u
    local.tee 9
    i32.mul
    local.set 7
    local.get 5
    local.set 6
    i32.const 0
    local.set 0
    local.get 1
    local.set 1
    local.get 1
    local.get 4
    i32.mul
    local.get 7
    i32.add
    local.set 7
    local.get 3
    local.set 0
    local.get 2
    local.set 1
    i32.const 0
    local.set 6
    local.get 0
    local.set 0
    local.get 0
    local.get 5
    i32.mul
    local.get 7
    i32.add
    local.get 4
    i32.const 65535
    i32.and
    local.tee 4
    local.get 5
    i32.const 65535
    i32.and
    local.tee 5
    i32.mul
    local.tee 2
    i32.const 16
    i32.shr_u
    local.get 4
    local.get 9
    i32.mul
    i32.add
    local.tee 4
    i32.const 16
    i32.shr_u
    i32.add
    local.get 5
    local.get 8
    i32.mul
    local.get 4
    i32.const 65535
    i32.and
    i32.add
    local.tee 4
    i32.const 16
    i32.shr_u
    i32.add
    local.set 0
    local.get 0
    local.set 1
    i32.const 0
    local.set 0
    local.get 1
    global.set 6
    local.get 0
    local.get 2
    i32.const 65535
    i32.and
    local.get 4
    i32.const 16
    i32.shl
    i32.or
    i32.or
    return)
  (func (;46;) (type 3) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            local.set 6
                            local.get 0
                            local.set 4
                            local.get 1
                            local.set 4
                            local.get 4
                            local.tee 8
                            if  ;; label = @13
                              local.get 3
                              local.set 5
                              local.get 2
                              local.tee 9
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 9
                              local.set 6
                              i32.const 0
                              local.set 4
                              local.get 5
                              local.set 5
                              local.get 5
                              local.tee 6
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 6
                              i32.clz
                              local.get 8
                              i32.clz
                              i32.sub
                              local.tee 8
                              i32.const 31
                              i32.le_u
                              br_if 5 (;@8;)
                              br 11 (;@2;)
                            end
                          end
                          local.get 2
                          local.set 5
                          local.get 3
                          local.tee 4
                          i32.const 1
                          i32.eq
                          local.get 4
                          i32.const 1
                          i32.gt_u
                          i32.or
                          br_if 9 (;@2;)
                          local.get 0
                          local.get 5
                          local.get 0
                          local.get 5
                          i32.div_u
                          local.tee 8
                          i32.mul
                          i32.sub
                          global.set 4
                          i32.const 0
                          global.set 5
                          i32.const 0
                          global.set 6
                          local.get 8
                          return
                        end
                        local.get 3
                        local.set 4
                        local.get 2
                        local.set 10
                        i32.const 0
                        local.set 5
                        local.get 4
                        local.set 4
                        local.get 4
                        local.set 9
                        local.get 1
                        local.set 5
                        local.get 0
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 9
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 9
                        i32.const 1
                        i32.sub
                        local.tee 6
                        local.get 9
                        i32.and
                        br_if 4 (;@6;)
                        local.get 0
                        local.set 1
                        i32.const 0
                        local.set 0
                        local.get 6
                        local.get 8
                        i32.and
                        local.set 5
                        local.get 5
                        local.set 4
                        i32.const 0
                        local.get 1
                        i32.or
                        global.set 4
                        local.get 0
                        local.get 4
                        i32.or
                        global.set 5
                        local.get 8
                        local.get 9
                        call 50
                        i32.shr_u
                        local.set 0
                        i32.const 0
                        global.set 6
                        local.get 0
                        return
                      end
                      unreachable
                    end
                    local.get 9
                    i32.const 1
                    i32.sub
                    local.tee 6
                    local.get 9
                    i32.and
                    i32.eqz
                    br_if 3 (;@5;)
                    i32.const 0
                    local.get 9
                    i32.clz
                    i32.const 33
                    i32.add
                    local.get 8
                    i32.clz
                    i32.sub
                    local.tee 8
                    i32.sub
                    local.set 9
                    br 5 (;@3;)
                  end
                  i32.const 63
                  local.get 8
                  i32.sub
                  local.set 9
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 8
                  br 4 (;@3;)
                end
                local.get 8
                local.get 8
                local.get 9
                i32.div_u
                local.tee 6
                local.get 9
                i32.mul
                i32.sub
                local.set 4
                local.get 4
                local.set 5
                i32.const 0
                global.set 4
                local.get 5
                global.set 5
                i32.const 0
                global.set 6
                local.get 6
                return
              end
              local.get 9
              i32.clz
              local.get 8
              i32.clz
              i32.sub
              local.tee 8
              i32.const 31
              i32.lt_u
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 0
            local.get 6
            i32.and
            global.set 4
            i32.const 0
            global.set 5
            local.get 9
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            local.get 1
            local.set 4
            local.get 0
            local.set 10
            local.get 9
            call 50
            local.tee 6
            i32.const 31
            i32.and
            local.set 7
            local.get 6
            i32.const 63
            i32.and
            i32.const 32
            i32.ge_u
            if (result i32)  ;; label = @5
              i32.const 0
              local.set 5
              local.get 4
              local.get 7
              i32.shr_u
            else
              local.get 4
              local.get 7
              i32.shr_u
              local.set 5
              i32.const 1
              local.get 7
              i32.shl
              i32.const 1
              i32.sub
              local.get 4
              i32.and
              i32.const 32
              local.get 7
              i32.sub
              i32.shl
              local.get 10
              local.get 7
              i32.shr_u
              i32.or
            end
            local.set 10
            local.get 5
            global.set 6
            local.get 10
            return
          end
          i32.const 63
          local.get 8
          i32.sub
          local.set 9
          local.get 8
          i32.const 1
          i32.add
          local.set 8
        end
        local.get 1
        local.set 10
        local.get 0
        local.set 4
        local.get 8
        i32.const 63
        i32.and
        local.tee 6
        i32.const 31
        i32.and
        local.set 7
        local.get 6
        i32.const 63
        i32.and
        i32.const 32
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 0
          local.set 5
          local.get 1
          local.get 7
          i32.shr_u
        else
          local.get 10
          local.get 7
          i32.shr_u
          local.set 5
          i32.const 1
          local.get 7
          i32.shl
          i32.const 1
          i32.sub
          local.get 10
          i32.and
          i32.const 32
          local.get 7
          i32.sub
          i32.shl
          local.get 4
          local.get 7
          i32.shr_u
          i32.or
        end
        local.set 13
        local.get 5
        local.set 11
        local.get 1
        local.set 5
        local.get 0
        local.set 10
        local.get 9
        i32.const 63
        i32.and
        local.tee 6
        i32.const 31
        i32.and
        local.set 7
        local.get 6
        i32.const 63
        i32.and
        i32.const 32
        i32.ge_u
        if (result i32)  ;; label = @3
          local.get 0
          local.get 7
          i32.shl
          local.set 4
          i32.const 0
        else
          i32.const 1
          local.get 7
          i32.shl
          i32.const 1
          i32.sub
          local.get 10
          i32.const 32
          local.get 7
          i32.sub
          i32.shr_u
          i32.and
          local.get 5
          local.get 7
          i32.shl
          i32.or
          local.set 4
          local.get 10
          local.get 7
          i32.shl
        end
        local.set 0
        local.get 4
        local.set 1
        block  ;; label = @3
          local.get 8
          if  ;; label = @4
            local.get 2
            local.tee 5
            i32.const 1
            i32.sub
            local.set 15
            local.get 3
            local.get 5
            i32.eqz
            i32.sub
            local.set 9
            loop  ;; label = @5
              local.get 11
              local.set 6
              local.get 13
              local.set 4
              local.get 6
              i32.const 1
              i32.shl
              local.get 4
              i32.const 31
              i32.shr_u
              i32.or
              local.set 5
              local.get 4
              i32.const 1
              i32.shl
              local.set 12
              local.get 5
              local.set 10
              local.get 1
              local.set 5
              local.get 0
              local.set 6
              i32.const 0
              local.set 4
              local.get 5
              i32.const 31
              i32.shr_u
              local.set 5
              local.get 5
              local.get 12
              i32.or
              local.tee 13
              local.set 16
              local.get 4
              local.get 10
              i32.or
              local.tee 11
              local.set 5
              local.get 2
              local.set 17
              local.get 15
              local.tee 4
              local.get 13
              local.tee 6
              i32.sub
              local.set 10
              local.get 9
              local.get 4
              local.get 6
              i32.lt_u
              local.get 11
              i32.add
              i32.sub
              local.set 7
              local.get 10
              local.set 6
              local.get 7
              i32.const 31
              i32.shr_s
              local.set 4
              local.get 7
              i32.const 31
              i32.shr_s
              local.tee 14
              local.set 6
              local.get 4
              local.set 12
              local.get 3
              local.get 12
              i32.and
              local.set 7
              local.get 16
              local.tee 4
              local.get 6
              local.get 17
              i32.and
              local.tee 6
              i32.sub
              local.set 13
              local.get 5
              local.get 4
              local.get 6
              i32.lt_u
              local.get 7
              i32.add
              i32.sub
              local.set 11
              local.get 18
              local.set 7
              local.get 19
              local.set 5
              local.get 1
              local.set 10
              local.get 0
              local.set 6
              local.get 10
              i32.const 1
              i32.shl
              local.get 6
              i32.const 31
              i32.shr_u
              i32.or
              local.set 4
              local.get 6
              i32.const 1
              i32.shl
              local.set 0
              local.get 0
              local.get 7
              i32.or
              local.set 0
              local.get 4
              local.get 5
              i32.or
              local.set 1
              local.get 14
              i32.const 1
              i32.and
              local.tee 14
              local.set 18
              i32.const 0
              local.set 12
              local.get 8
              i32.const 1
              i32.sub
              local.tee 8
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
        end
        local.get 13
        global.set 4
        local.get 11
        global.set 5
        local.get 14
        local.set 3
        local.get 12
        local.set 2
        local.get 1
        local.set 10
        local.get 0
        local.set 6
        local.get 10
        i32.const 1
        i32.shl
        local.get 6
        i32.const 31
        i32.shr_u
        i32.or
        local.set 4
        local.get 6
        i32.const 1
        i32.shl
        local.set 0
        local.get 2
        local.get 4
        i32.or
        global.set 6
        local.get 0
        local.get 3
        i32.or
        return
      end
      local.get 0
      global.set 4
      local.get 1
      global.set 5
      i32.const 0
      local.set 0
      i32.const 0
      local.set 1
    end
    local.get 1
    global.set 6
    local.get 0
    return)
  (func (;47;) (type 3) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call 45
    local.set 3
    local.get 3
    return)
  (func (;48;) (type 3) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call 46
    local.set 3
    local.get 3
    return)
  (func (;49;) (type 1) (param i32 i32) (result i32)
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
  (func (;50;) (type 2) (param i32) (result i32)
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
  (table (;0;) 3 3 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 13568))
  (global (;1;) i32 (i32.const 768))
  (global (;2;) i32 (i32.const 2816))
  (global (;3;) i32 (i32.const 13568))
  (global (;4;) (mut i32) (i32.const 0))
  (global (;5;) (mut i32) (i32.const 0))
  (global (;6;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "buf" (global 1))
  (export "out" (global 2))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 34))
  (export "malloc" (func 36))
  (export "htonl" (func 43))
  (export "htons" (func 44))
  (export "ntohs" (func 44))
  (export "__heap_base" (global 3))
  (export "stackSave" (func 40))
  (export "stackRestore" (func 41))
  (export "stackAlloc" (func 42))
  (elem (;0;) (i32.const 1) func 1 35)
  (data (;0;) (i32.const 64) "\02")
  (data (;1;) (i32.const 80) "\03\00\00\00\05\00\00\00\07\00\00\00\0b\00\00\00\0d\00\00\00\11\00\00\00\13\00\00\00\17\00\00\00\1d\00\00\00\1f\00\00\00%\00\00\00)\00\00\00+\00\00\00/\00\00\005\00\00\00;\00\00\00=\00\00\00C\00\00\00G\00\00\00I\00\00\00O\00\00\00S\00\00\00Y\00\00\00a\00\00\00e\00\00\00g\00\00\00k\00\00\00m\00\00\00q\00\00\00\7f\00\00\00\83\00\00\00\89\00\00\00\8b\00\00\00\95\00\00\00\97\00\00\00\9d\00\00\00\a3\00\00\00\a7\00\00\00\ad\00\00\00\b3\00\00\00\b5\00\00\00\bf\00\00\00\c1\00\00\00\c5\00\00\00\c7\00\00\00\d3\00\00\00\df\00\00\00\e3\00\00\00\e5\00\00\00\e9\00\00\00\ef\00\00\00\f1\00\00\00\fb\00\00\00\01\01\00\00\07\01\00\00\0d\01\00\00\0f\01\00\00\15\01\00\00\19\01\00\00\1b\01\00\00%\01\00\003\01\00\007\01\00\009\01\00\00=\01\00\00K\01\00\00Q\01\00\00[\01\00\00]\01\00\00a\01\00\00g\01\00\00o\01\00\00u\01\00\00{\01\00\00\7f\01\00\00\85\01\00\00\8d\01\00\00\91\01\00\00\99\01\00\00\a3\01\00\00\a5\01\00\00\af\01\00\00\b1\01\00\00\b7\01\00\00\bb\01\00\00\c1\01\00\00\c9\01\00\00\cd\01\00\00\cf\01\00\00\d3\01\00\00\df\01\00\00\e7\01\00\00\eb\01\00\00\f3\01\00\00\f7\01\00\00\fd\01\00\00\09\02\00\00\0b\02\00\00\1d\02\00\00#\02\00\00-\02\00\003\02\00\009\02\00\00;\02\00\00A\02\00\00K\02\00\00Q\02\00\00W\02\00\00Y\02\00\00_\02\00\00e\02\00\00i\02\00\00k\02\00\00w\02\00\00\81\02\00\00\83\02\00\00\87\02\00\00\8d\02\00\00\93\02\00\00\95\02\00\00\a1\02\00\00\a5\02\00\00\ab\02\00\00\b3\02\00\00\bd\02\00\00\c5\02\00\00\cf\02\00\00\d7\02\00\00\dd\02\00\00\e3\02\00\00\e7\02\00\00\ef\02\00\00\f5\02\00\00\f9\02\00\00\01\03\00\00\05\03\00\00\13\03\00\00\1d\03\00\00)\03\00\00+\03\00\005\03\00\007\03\00\00;\03\00\00=\03\00\00G\03\00\00U\03\00\00Y\03\00\00[\03\00\00_\03\00\00m\03\00\00q\03\00\00s\03\00\00w\03\00\00\8b\03\00\00\8f\03\00\00\97\03\00\00\a1\03\00\00\a9\03\00\00\ad\03\00\00\b3\03\00\00\b9\03\00\00\c7\03\00\00\cb\03\00\00\d1\03\00\00\d7\03\00\00\df\03\00\00\e5\03\00\00\99\ff\ff\ff")
  (data (;2;) (i32.const 752) "9\05\00\00\005"))
