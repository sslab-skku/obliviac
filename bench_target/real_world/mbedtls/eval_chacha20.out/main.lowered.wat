(module
  (type (;0;) (func (param i32 i32 i32) (result i32)))
  (type (;1;) (func (param i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;3;) (func (result i32)))
  (type (;4;) (func (param i32 i32) (result i32)))
  (type (;5;) (func (param i32 i32)))
  (type (;6;) (func (param i32 i32 i32 i32)))
  (type (;7;) (func (param i32 i32 i32)))
  (type (;8;) (func (param i32)))
  (func (;0;) (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 20
    global.set 0
    local.get 20
    i32.const 8
    i32.add
    local.tee 9
    i32.const 0
    i32.const 64
    i32.const 64
    i32.load
    call_indirect (type 0)
    drop
    local.get 9
    i32.const -64
    i32.sub
    i32.const 0
    i32.const 64
    i32.const 64
    i32.load
    call_indirect (type 0)
    drop
    local.get 9
    i32.const 64
    i32.store offset=128
    local.get 9
    i32.const 132
    i32.add
    i32.const 0
    i32.const 72
    i32.const 64
    i32.load
    call_indirect (type 0)
    drop
    local.get 9
    i32.const 224
    i32.add
    local.tee 1
    i32.const 0
    i32.store
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 9
    i32.const 216
    i32.add
    local.tee 1
    i32.const 0
    i32.store
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 9
    local.tee 1
    i32.const 0
    i32.store offset=208
    local.get 1
    i32.const 0
    i32.store offset=212
    local.get 0
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 20
        i32.const 8
        i32.add
        local.tee 5
        local.tee 1
        i32.const 2036477234
        i32.store offset=8
        local.get 1
        i32.const 1797285236
        i32.store offset=12
        local.get 5
        i32.const 1634760805
        i32.store
        local.get 1
        i32.const 857760878
        i32.store offset=4
        local.get 1
        i32.const 80
        i32.load8_u
        i32.const 81
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 82
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 83
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=16
        local.get 1
        i32.const 84
        i32.load8_u
        i32.const 85
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 86
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 87
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=20
        local.get 1
        i32.const 88
        i32.load8_u
        i32.const 89
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 90
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 91
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=24
        local.get 1
        i32.const 92
        i32.load8_u
        i32.const 93
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 94
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 95
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=28
        local.get 1
        i32.const 96
        i32.load8_u
        i32.const 97
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 98
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 99
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=32
        local.get 1
        i32.const 100
        i32.load8_u
        i32.const 101
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 102
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 103
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=36
        local.get 1
        i32.const 104
        i32.load8_u
        i32.const 105
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 106
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 107
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=40
        local.get 1
        i32.const 108
        i32.load8_u
        i32.const 109
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 110
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 111
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=44
        global.get 0
        i32.const -64
        i32.add
        local.tee 9
        global.set 0
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        i32.const 144
        i32.load8_u
        i32.const 145
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 146
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 147
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=52
        local.get 1
        i32.const 148
        i32.load8_u
        i32.const 149
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 150
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 151
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=56
        local.get 1
        i32.const 152
        i32.load8_u
        i32.const 153
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.const 154
        i32.load8_u
        i32.const 16
        i32.shl
        i32.const 155
        i32.load8_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        i32.store offset=60
        local.get 1
        i32.const -64
        i32.sub
        i32.const 0
        i32.const 64
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
        local.get 1
        i32.const 64
        i32.store offset=128
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 9
            i32.const 56
            i32.add
            local.tee 1
            i32.const 0
            i32.store
            local.get 1
            i32.const 0
            i32.store offset=4
          end
          local.get 9
          i32.const 48
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 9
          i32.const 40
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 9
          i32.const 32
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 9
          i32.const 24
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 9
          i32.const 16
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 9
          local.tee 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          i32.const 0
          local.get 5
          i32.const 64
          local.get 1
          local.get 1
          call 1
          local.tee 7
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const 132
          i32.add
          local.tee 8
          local.get 1
          i32.load8_u offset=3
          i32.const 24
          i32.shl
          i32.const 251658240
          i32.and
          local.get 1
          i32.load8_u
          local.get 1
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=2
          i32.const 16
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 8
          local.get 1
          i32.load8_u offset=4
          local.get 1
          i32.load8_u offset=5
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=6
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=7
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.const 268435452
          i32.and
          i32.store offset=4
          local.get 8
          local.get 1
          i32.load8_u offset=8
          local.get 1
          i32.load8_u offset=9
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=10
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=11
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.const 268435452
          i32.and
          i32.store offset=8
          local.get 8
          local.get 1
          i32.load8_u offset=12
          local.get 1
          i32.load8_u offset=13
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=14
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=15
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.const 268435452
          i32.and
          i32.store offset=12
          local.get 8
          local.get 1
          i32.load8_u offset=16
          local.get 1
          i32.load8_u offset=17
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=18
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=19
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.store offset=16
          local.get 8
          i32.const 20
          i32.add
          local.get 1
          i32.load8_u offset=20
          local.get 1
          i32.load8_u offset=21
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=22
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=23
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 8
          i32.const 24
          i32.add
          local.get 1
          i32.load8_u offset=24
          local.get 1
          i32.load8_u offset=25
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=26
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=27
          i32.const 24
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 1
          i32.load8_u offset=28
          local.get 1
          i32.load8_u offset=29
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.load8_u offset=30
          i32.const 16
          i32.shl
          local.get 1
          i32.load8_u offset=31
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.set 7
          local.get 8
          local.tee 1
          i32.const 0
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store offset=36
          local.get 1
          i32.const 28
          i32.add
          local.get 7
          i32.store
          local.get 1
          i32.const 40
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 8
          i32.const 48
          i32.add
          i32.const 0
          i32.store
          local.get 8
          i32.const 52
          i32.add
          i32.const 0
          i32.const 16
          i32.const 64
          i32.load
          call_indirect (type 0)
          drop
          local.get 8
          i32.const 0
          i32.store offset=68
          i32.const 0
          local.set 7
          local.get 5
          local.tee 1
          i32.const 0
          i32.store offset=208
          local.get 1
          i32.const 0
          i32.store offset=212
          local.get 1
          i32.const 1
          i32.store offset=224
          local.get 1
          i32.const 0
          i32.store offset=228
          local.get 1
          i32.const 216
          i32.add
          local.tee 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          i32.const 0
        end
        drop
        local.get 9
        i32.const 0
        i32.const 64
        i32.const 64
        i32.load
        call_indirect (type 0)
        drop
        block  ;; label = @3
          local.get 7
          br_if 0 (;@3;)
          i32.const -84
          local.set 7
          local.get 5
          i32.load offset=224
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.tee 2
          i32.load offset=208
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=212
          local.set 1
          local.get 4
          i32.store offset=208
          local.get 2
          local.get 1
          i32.store offset=212
          local.get 2
          i32.const 132
          i32.add
          i32.const 0
          i32.const 0
          call 3
          local.tee 7
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          i32.const -84
          local.set 12
          block  ;; label = @4
            local.get 2
            i32.load offset=224
            local.tee 7
            i32.const 1
            i32.sub
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 7
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 2
              i32.store offset=224
              local.get 2
              i32.load offset=208
              i32.const 15
              i32.and
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              local.tee 3
              i32.const 0
              i32.store8 offset=7
              local.get 3
              i32.const 0
              i32.store8 offset=8
              local.get 3
              i32.const 0
              i32.store8 offset=9
              local.get 3
              i32.const 0
              i32.store8 offset=10
              local.get 3
              i32.const 0
              i32.store8 offset=11
              local.get 3
              i32.const 0
              i32.store8 offset=12
              local.get 3
              i32.const 0
              i32.store8 offset=13
              local.get 3
              i32.const 0
              i32.store8 offset=14
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              i32.const 0
              i32.store offset=4
              local.get 2
              i32.const 132
              i32.add
              local.get 3
              i32.const 16
              local.get 7
              i32.sub
              call 3
              local.tee 12
              br_if 1 (;@4;)
            end
            local.get 5
            i32.load offset=216
            local.set 1
            local.get 2
            i32.load offset=220
            local.tee 3
            local.set 4
            local.get 1
            i32.const 32
            i32.add
            local.tee 6
            drop
            local.get 5
            local.get 6
            i32.store offset=216
            local.get 2
            local.get 6
            i32.const 32
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
            else
              local.get 4
            end
            i32.store offset=220
            block  ;; label = @5
              local.get 5
              i32.load offset=228
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 32
                i32.const 112
                i32.const 160
                call 1
                local.tee 12
                br_if 2 (;@4;)
                local.get 5
                i32.const 132
                i32.add
                i32.const 160
                i32.const 32
                call 3
                local.tee 12
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 5
              i32.const 132
              i32.add
              i32.const 112
              i32.const 32
              call 3
              local.tee 12
              br_if 1 (;@4;)
              local.get 5
              i32.const 32
              i32.const 112
              i32.const 160
              call 1
              local.tee 12
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 12
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 12
          local.tee 7
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 19
          global.set 0
          i32.const -84
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=224
                  br_table 3 (;@4;) 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 5
                i32.load offset=208
                i32.const 15
                i32.and
                local.tee 7
                i32.eqz
                br_if 1 (;@5;)
                local.get 19
                local.tee 2
                i32.const 0
                i32.store8 offset=7
                local.get 2
                i32.const 0
                i32.store8 offset=8
                local.get 2
                i32.const 0
                i32.store8 offset=9
                local.get 2
                i32.const 0
                i32.store8 offset=10
                local.get 2
                i32.const 0
                i32.store8 offset=11
                local.get 2
                i32.const 0
                i32.store8 offset=12
                local.get 2
                i32.const 0
                i32.store8 offset=13
                local.get 2
                i32.const 0
                i32.store8 offset=14
                local.get 2
                i32.const 0
                i32.store
                local.get 2
                i32.const 0
                i32.store offset=4
                local.get 5
                i32.const 132
                i32.add
                local.get 2
                i32.const 16
                local.get 7
                i32.sub
                call 3
                local.tee 7
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 5
              i32.load offset=216
              i32.const 15
              i32.and
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 19
              local.tee 2
              i32.const 0
              i32.store8 offset=7
              local.get 2
              i32.const 0
              i32.store8 offset=8
              local.get 2
              i32.const 0
              i32.store8 offset=9
              local.get 2
              i32.const 0
              i32.store8 offset=10
              local.get 2
              i32.const 0
              i32.store8 offset=11
              local.get 2
              i32.const 0
              i32.store8 offset=12
              local.get 2
              i32.const 0
              i32.store8 offset=13
              local.get 2
              i32.const 0
              i32.store8 offset=14
              local.get 2
              i32.const 0
              i32.store
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 5
              i32.const 132
              i32.add
              local.get 2
              i32.const 16
              local.get 7
              i32.sub
              call 3
              local.tee 7
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 3
            i32.store offset=224
            local.get 5
            local.tee 3
            i32.load offset=208
            local.set 1
            local.get 19
            local.tee 4
            local.get 3
            i32.load offset=212
            local.set 2
            local.get 1
            i32.store
            local.get 4
            local.get 2
            i32.store offset=4
            local.get 3
            i32.load offset=216
            local.set 1
            local.get 4
            local.tee 2
            local.get 3
            i32.load offset=220
            local.set 4
            local.get 1
            i32.store offset=8
            local.get 2
            local.get 4
            i32.store offset=12
            local.get 3
            i32.const 132
            i32.add
            local.tee 11
            local.get 2
            i32.const 16
            call 3
            local.tee 7
            br_if 0 (;@4;)
            local.get 11
            i32.load offset=68
            local.tee 5
            if  ;; label = @5
              local.get 5
              local.get 11
              i32.const 52
              i32.add
              local.tee 8
              i32.add
              i32.const 1
              i32.store8
              local.get 11
              local.get 11
              i32.load offset=68
              local.tee 7
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=68
              local.get 5
              local.get 8
              i32.add
              i32.const 0
              i32.const 15
              local.get 7
              i32.sub
              call 7
              drop
              local.get 11
              i32.const 1
              local.get 8
              i32.const 0
              call 4
            end
            local.get 11
            i32.const 28
            i32.add
            i32.load
            local.set 22
            local.get 11
            i32.const 24
            i32.add
            i32.load
            local.set 23
            local.get 11
            i32.const 20
            i32.add
            i32.load
            local.set 24
            local.get 11
            local.tee 3
            i32.load offset=16
            local.set 25
            local.get 3
            i32.const 48
            i32.add
            i32.load
            local.set 5
            local.get 3
            i32.const 44
            i32.add
            i32.load
            local.tee 26
            local.set 21
            local.get 3
            i32.const 40
            i32.add
            i32.load
            local.tee 12
            local.set 13
            local.get 3
            i32.const 36
            i32.add
            i32.load
            local.tee 8
            local.set 4
            i32.const 0
            local.set 6
            local.get 3
            i32.load offset=32
            local.tee 7
            i32.const 5
            i32.add
            local.tee 1
            i32.const 5
            i32.lt_u
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 6
            end
            local.set 6
            local.get 1
            local.set 15
            local.get 6
            local.set 17
            local.get 1
            local.set 2
            i32.const 0
            local.set 3
            local.get 6
            local.set 2
            local.get 3
            local.set 1
            local.get 4
            local.get 2
            local.tee 10
            i32.add
            local.tee 4
            local.tee 18
            local.set 2
            local.get 4
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
            else
              local.get 1
            end
            local.tee 1
            local.set 14
            local.get 2
            local.set 3
            i32.const 0
            local.set 6
            local.get 1
            local.set 2
            local.get 6
            local.tee 3
            local.set 4
            local.get 13
            local.get 2
            local.tee 10
            i32.add
            local.tee 2
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
            else
              local.get 4
            end
            local.set 4
            local.get 2
            local.set 16
            local.get 4
            local.set 13
            local.get 2
            local.set 6
            i32.const 0
            local.set 1
            local.get 4
            local.set 4
            local.get 1
            local.set 2
            local.get 21
            local.get 4
            local.tee 10
            i32.add
            local.tee 3
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
            else
              local.get 2
            end
            local.set 2
            local.get 3
            local.set 27
            local.get 2
            local.set 21
            local.get 3
            local.set 1
            i32.const 0
            local.set 4
            local.get 2
            local.set 2
            local.get 7
            local.get 2
            local.get 5
            i32.add
            i32.const 2
            i32.shr_u
            local.tee 5
            i32.const 1
            i32.sub
            local.tee 11
            i32.and
            local.get 15
            i32.const 0
            local.get 5
            i32.sub
            local.tee 5
            i32.and
            i32.or
            local.set 2
            i32.const 144
            i32.const 0
            local.set 3
            local.get 25
            local.get 2
            local.tee 10
            i32.add
            local.tee 6
            local.tee 15
            i32.store8
            local.get 6
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 3
            end
            local.tee 3
            local.set 17
            local.get 15
            local.set 4
            local.get 3
            i32.const 24
            i32.shr_u
            local.set 2
            local.get 3
            i32.const 16777215
            i32.and
            i32.const 8
            i32.shl
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            local.set 4
            i32.const 147
            local.get 4
            i32.store8
            local.get 17
            local.set 2
            local.get 15
            local.set 3
            local.get 2
            i32.const 16
            i32.shr_u
            local.set 4
            local.get 2
            i32.const 65535
            i32.and
            i32.const 16
            i32.shl
            local.get 3
            i32.const 16
            i32.shr_u
            i32.or
            local.set 2
            i32.const 146
            local.get 2
            i32.store8
            local.get 17
            local.set 4
            local.get 15
            local.set 2
            local.get 4
            i32.const 8
            i32.shr_u
            local.set 3
            local.get 4
            i32.const 255
            i32.and
            i32.const 24
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            local.set 2
            i32.const 145
            local.get 2
            i32.store8
            i32.const 0
            local.set 6
            local.get 8
            local.get 11
            i32.and
            local.get 18
            local.get 5
            i32.and
            i32.or
            local.get 24
            local.tee 10
            i32.add
            local.tee 1
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 6
            end
            local.set 6
            local.get 1
            local.set 14
            local.get 6
            local.set 2
            local.get 17
            local.set 6
            local.get 15
            local.set 3
            i32.const 0
            local.set 4
            local.get 6
            local.set 3
            local.get 2
            local.get 4
            i32.add
            local.set 1
            local.get 14
            local.get 3
            local.tee 10
            i32.add
            local.tee 2
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
            else
              local.get 1
            end
            local.set 1
            local.get 2
            local.set 18
            i32.const 148
            local.get 1
            local.set 14
            local.get 2
            i32.store8
            local.get 2
            local.set 4
            local.get 1
            i32.const 24
            i32.shr_u
            local.set 6
            local.get 1
            i32.const 16777215
            i32.and
            i32.const 8
            i32.shl
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            local.set 2
            i32.const 151
            local.get 2
            i32.store8
            local.get 14
            local.set 6
            local.get 18
            local.set 1
            local.get 6
            i32.const 16
            i32.shr_u
            local.set 4
            local.get 6
            i32.const 65535
            i32.and
            i32.const 16
            i32.shl
            local.get 1
            i32.const 16
            i32.shr_u
            i32.or
            local.set 2
            i32.const 150
            local.get 2
            i32.store8
            local.get 14
            local.set 4
            local.get 18
            local.set 6
            local.get 4
            i32.const 8
            i32.shr_u
            local.set 1
            local.get 4
            i32.const 255
            i32.and
            i32.const 24
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            local.set 2
            i32.const 149
            local.get 2
            i32.store8
            i32.const 0
            local.set 2
            local.get 11
            local.get 12
            i32.and
            local.get 16
            local.get 5
            i32.and
            i32.or
            local.get 23
            local.tee 10
            i32.add
            local.tee 3
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 2
            end
            local.set 2
            local.get 3
            local.set 6
            local.get 2
            local.set 3
            local.get 14
            local.set 2
            local.get 18
            local.set 1
            i32.const 0
            local.set 4
            local.get 2
            local.set 2
            i32.const 152
            local.get 3
            local.get 4
            i32.add
            local.set 3
            local.get 6
            local.get 2
            local.tee 10
            i32.add
            local.tee 6
            local.tee 16
            i32.store8
            local.get 6
            local.get 10
            i32.lt_u
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
            else
              local.get 3
            end
            local.tee 3
            local.set 13
            local.get 16
            local.set 4
            local.get 3
            i32.const 24
            i32.shr_u
            local.set 2
            local.get 3
            i32.const 16777215
            i32.and
            i32.const 8
            i32.shl
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            local.set 4
            i32.const 155
            local.get 4
            i32.store8
            local.get 13
            local.set 2
            local.get 16
            local.set 3
            local.get 2
            i32.const 16
            i32.shr_u
            local.set 4
            local.get 2
            i32.const 65535
            i32.and
            i32.const 16
            i32.shl
            local.get 3
            i32.const 16
            i32.shr_u
            i32.or
            local.set 2
            i32.const 154
            local.get 2
            i32.store8
            local.get 13
            local.set 4
            local.get 16
            local.set 2
            local.get 4
            i32.const 8
            i32.shr_u
            local.set 3
            local.get 4
            i32.const 255
            i32.and
            i32.const 24
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            local.set 2
            i32.const 153
            local.get 2
            i32.store8
            local.get 13
            local.set 3
            local.get 16
            local.set 4
            i32.const 0
            local.set 2
            local.get 3
            local.set 4
            i32.const 156
            local.get 4
            local.get 22
            local.get 11
            local.get 26
            i32.and
            local.get 27
            local.get 5
            i32.and
            i32.or
            i32.add
            i32.add
            local.tee 5
            i32.store8
            i32.const 159
            local.get 5
            i32.const 24
            i32.shr_u
            i32.store8
            i32.const 158
            local.get 5
            i32.const 16
            i32.shr_u
            i32.store8
            i32.const 157
            local.get 5
            i32.const 8
            i32.shr_u
            i32.store8
            i32.const 0
            local.set 7
          end
          local.get 19
          i32.const 16
          i32.add
          global.set 0
        end
        local.get 9
        i32.const -64
        i32.sub
        global.set 0
        local.get 7
        local.set 5
        local.get 28
        i32.const 1
        i32.add
        local.tee 28
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 20
    i32.const 240
    i32.add
    global.set 0
    local.get 5
    return)
  (func (;1;) (type 2) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=128
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 63
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.get 8
          i32.add
          local.get 0
          local.get 4
          i32.add
          i32.const -64
          i32.sub
          i32.load8_u
          local.get 2
          local.get 8
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get 0
          local.get 0
          i32.load offset=128
          i32.const 1
          i32.add
          local.tee 4
          i32.store offset=128
          local.get 8
          i32.const 1
          i32.add
          local.set 8
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      i32.const -64
      i32.sub
      local.set 7
      local.get 1
      i32.const 64
      i32.ge_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 7
          call 2
          local.get 0
          local.get 0
          i32.load offset=48
          i32.const 1
          i32.add
          i32.store offset=48
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 3
            local.get 4
            local.get 8
            i32.add
            local.tee 5
            i32.add
            local.get 4
            local.get 7
            i32.add
            i32.load8_u
            local.get 2
            local.get 5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 1
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 1
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 2
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 2
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 3
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 3
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 4
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 4
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 5
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 5
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 6
            i32.add
            local.tee 6
            i32.add
            local.get 7
            local.get 4
            i32.const 6
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 6
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 3
            local.get 5
            i32.const 7
            i32.add
            local.tee 5
            i32.add
            local.get 7
            local.get 4
            i32.const 7
            i32.or
            i32.add
            i32.load8_u
            local.get 2
            local.get 5
            i32.add
            i32.load8_u
            i32.xor
            i32.store8
            local.get 4
            i32.const 56
            i32.lt_u
            local.set 5
            local.get 4
            i32.const 8
            i32.add
            local.set 4
            local.get 5
            br_if 0 (;@4;)
          end
          local.get 8
          i32.const -64
          i32.sub
          local.set 8
          local.get 1
          i32.const -64
          i32.add
          local.tee 1
          i32.const 63
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 7
      call 2
      local.get 0
      local.get 0
      i32.load offset=48
      i32.const 1
      i32.add
      i32.store offset=48
      i32.const 0
      local.set 4
      local.get 1
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const -2
        i32.and
        local.set 7
        local.get 0
        i32.const -64
        i32.sub
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 4
          local.get 8
          i32.add
          local.tee 6
          i32.add
          local.get 4
          local.get 5
          i32.add
          i32.load8_u
          local.get 2
          local.get 6
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get 3
          local.get 4
          i32.const 1
          i32.or
          local.tee 6
          local.get 8
          i32.add
          local.tee 9
          i32.add
          local.get 5
          local.get 6
          i32.add
          i32.load8_u
          local.get 2
          local.get 9
          i32.add
          i32.load8_u
          i32.xor
          i32.store8
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 7
          i32.const 2
          i32.sub
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 4
        local.get 8
        i32.add
        local.tee 8
        i32.add
        local.get 0
        local.get 4
        i32.add
        i32.const -64
        i32.sub
        i32.load8_u
        local.get 2
        local.get 8
        i32.add
        i32.load8_u
        i32.xor
        i32.store8
      end
      local.get 0
      local.get 1
      i32.store offset=128
    end
    i32.const 0
    return)
  (func (;2;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 0
    i32.const 40
    i32.add
    local.tee 6
    i32.load
    local.tee 9
    local.set 4
    local.get 2
    i32.const 40
    i32.add
    local.tee 3
    local.get 6
    i32.load offset=4
    local.tee 5
    local.set 12
    local.get 4
    i32.store
    local.get 3
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 56
    i32.add
    local.tee 6
    i32.load
    local.tee 13
    local.set 4
    local.get 2
    i32.const 56
    i32.add
    local.tee 5
    local.get 6
    i32.load offset=4
    local.tee 3
    local.set 19
    local.get 4
    i32.store
    local.get 5
    local.get 3
    i32.store offset=4
    local.get 0
    i32.const 24
    i32.add
    local.tee 6
    i32.load
    local.tee 10
    local.set 4
    local.get 2
    i32.const 24
    i32.add
    local.tee 3
    local.get 6
    i32.load offset=4
    local.tee 5
    local.set 11
    local.get 4
    i32.store
    local.get 3
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 32
    i32.add
    local.tee 6
    i32.load
    local.tee 14
    local.set 4
    local.get 2
    i32.const 32
    i32.add
    local.tee 5
    local.get 6
    i32.load offset=4
    local.tee 3
    local.set 15
    local.get 4
    i32.store
    local.get 5
    local.get 3
    i32.store offset=4
    local.get 0
    i32.const 48
    i32.add
    local.tee 6
    i32.load
    local.tee 16
    local.set 4
    local.get 2
    i32.const 48
    i32.add
    local.tee 3
    local.get 6
    i32.load offset=4
    local.tee 5
    local.set 17
    local.get 4
    i32.store
    local.get 3
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 16
    i32.add
    local.tee 6
    i32.load
    local.tee 18
    local.set 4
    local.get 2
    i32.const 16
    i32.add
    local.tee 5
    local.get 6
    i32.load offset=4
    local.tee 3
    local.set 20
    local.get 4
    i32.store
    local.get 5
    local.get 3
    i32.store offset=4
    local.get 0
    i32.load
    local.tee 21
    local.set 3
    local.get 2
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 3
    i32.store
    local.get 2
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 8
    i32.add
    local.tee 6
    i32.load
    local.tee 22
    local.set 4
    local.get 2
    local.get 6
    i32.load offset=4
    local.set 3
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 9
    local.set 12
    local.get 13
    local.set 19
    local.get 22
    local.set 13
    local.get 10
    local.set 7
    local.get 16
    local.set 15
    local.get 18
    local.set 9
    local.get 21
    local.set 8
    local.get 2
    i32.load offset=4
    local.set 16
    local.get 2
    i32.load offset=44
    local.set 17
    local.get 2
    i32.load offset=60
    local.set 18
    local.get 2
    i32.load offset=12
    local.set 20
    local.get 2
    i32.load offset=28
    local.set 10
    local.get 2
    i32.load offset=36
    local.set 21
    local.get 2
    i32.load offset=52
    local.set 22
    local.get 2
    i32.load offset=20
    local.set 11
    loop  ;; label = @1
      local.get 10
      local.get 17
      local.get 18
      local.get 10
      local.get 20
      i32.add
      local.tee 20
      i32.xor
      i32.const 16
      call 19
      local.tee 18
      i32.add
      local.tee 17
      i32.xor
      i32.const 12
      call 19
      local.tee 10
      local.get 20
      i32.add
      local.tee 4
      local.get 9
      local.get 14
      local.get 15
      local.get 8
      local.get 9
      i32.add
      local.tee 8
      i32.xor
      i32.const 16
      call 19
      local.tee 14
      i32.add
      local.tee 15
      i32.xor
      i32.const 12
      call 19
      local.tee 9
      local.get 8
      i32.add
      local.tee 8
      local.get 14
      i32.xor
      i32.const 8
      call 19
      local.tee 5
      local.get 15
      i32.add
      local.tee 14
      local.get 9
      i32.xor
      i32.const 7
      call 19
      local.tee 9
      i32.add
      local.tee 15
      local.get 7
      local.get 12
      local.get 19
      local.get 7
      local.get 13
      i32.add
      local.tee 13
      i32.xor
      i32.const 16
      call 19
      local.tee 19
      i32.add
      local.tee 12
      i32.xor
      i32.const 12
      call 19
      local.tee 7
      local.get 13
      i32.add
      local.tee 13
      local.get 19
      i32.xor
      i32.const 8
      call 19
      local.tee 6
      i32.xor
      i32.const 16
      call 19
      local.tee 19
      local.get 11
      local.get 22
      local.get 11
      local.get 16
      i32.add
      local.tee 16
      i32.xor
      i32.const 16
      call 19
      local.tee 20
      local.get 21
      i32.add
      local.tee 21
      i32.xor
      i32.const 12
      call 19
      local.tee 11
      local.get 16
      i32.add
      local.tee 16
      local.get 20
      i32.xor
      i32.const 8
      call 19
      local.tee 22
      local.get 21
      i32.add
      local.tee 3
      i32.add
      local.tee 21
      local.get 9
      i32.xor
      i32.const 12
      call 19
      local.tee 9
      local.get 15
      i32.add
      local.tee 20
      local.get 19
      i32.xor
      i32.const 8
      call 19
      local.tee 19
      local.get 21
      i32.add
      local.tee 21
      local.get 9
      i32.xor
      i32.const 7
      call 19
      local.set 9
      local.get 14
      local.get 22
      local.get 13
      local.get 17
      local.get 4
      local.get 18
      i32.xor
      i32.const 8
      call 19
      local.tee 18
      i32.add
      local.tee 15
      local.get 10
      i32.xor
      i32.const 7
      call 19
      local.tee 10
      i32.add
      local.tee 13
      i32.xor
      i32.const 16
      call 19
      local.tee 17
      i32.add
      local.tee 14
      local.get 10
      i32.xor
      i32.const 12
      call 19
      local.tee 10
      local.get 13
      i32.add
      local.tee 13
      local.get 17
      i32.xor
      i32.const 8
      call 19
      local.tee 22
      local.get 14
      i32.add
      local.tee 14
      local.get 10
      i32.xor
      i32.const 7
      call 19
      local.set 10
      local.get 15
      local.get 16
      local.get 6
      local.get 12
      i32.add
      local.tee 12
      local.get 7
      i32.xor
      i32.const 7
      call 19
      local.tee 7
      i32.add
      local.tee 16
      local.get 5
      i32.xor
      i32.const 16
      call 19
      local.tee 17
      i32.add
      local.tee 4
      local.get 7
      i32.xor
      i32.const 12
      call 19
      local.tee 7
      local.get 16
      i32.add
      local.tee 16
      local.get 17
      i32.xor
      i32.const 8
      call 19
      local.tee 15
      local.get 4
      i32.add
      local.tee 17
      local.get 7
      i32.xor
      i32.const 7
      call 19
      local.set 7
      local.get 12
      local.get 18
      local.get 8
      local.get 3
      local.get 11
      i32.xor
      i32.const 7
      call 19
      local.tee 11
      i32.add
      local.tee 8
      i32.xor
      i32.const 16
      call 19
      local.tee 18
      i32.add
      local.tee 12
      local.get 11
      i32.xor
      i32.const 12
      call 19
      local.tee 11
      local.get 8
      i32.add
      local.tee 8
      local.get 18
      i32.xor
      i32.const 8
      call 19
      local.tee 18
      local.get 12
      i32.add
      local.tee 12
      local.get 11
      i32.xor
      i32.const 7
      call 19
      local.set 11
      local.get 23
      i32.const 1
      i32.add
      local.tee 23
      i32.const 10
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 8
    local.get 0
    i32.load
    i32.add
    local.tee 8
    i32.store
    local.get 2
    local.get 16
    local.get 0
    i32.load offset=4
    i32.add
    i32.store offset=4
    local.get 2
    local.get 13
    local.get 0
    i32.load offset=8
    i32.add
    i32.store offset=8
    local.get 2
    local.get 20
    local.get 0
    i32.load offset=12
    i32.add
    i32.store offset=12
    local.get 2
    local.get 9
    local.get 0
    i32.load offset=16
    i32.add
    i32.store offset=16
    local.get 2
    local.get 11
    local.get 0
    i32.load offset=20
    i32.add
    i32.store offset=20
    local.get 2
    local.get 7
    local.get 0
    i32.load offset=24
    i32.add
    i32.store offset=24
    local.get 2
    local.get 10
    local.get 0
    i32.load offset=28
    i32.add
    i32.store offset=28
    local.get 2
    local.get 14
    local.get 0
    i32.load offset=32
    i32.add
    i32.store offset=32
    local.get 2
    local.get 21
    local.get 0
    i32.load offset=36
    i32.add
    i32.store offset=36
    local.get 2
    local.get 12
    local.get 0
    i32.load offset=40
    i32.add
    i32.store offset=40
    local.get 2
    local.get 17
    local.get 0
    i32.load offset=44
    i32.add
    i32.store offset=44
    local.get 2
    local.get 15
    local.get 0
    i32.load offset=48
    i32.add
    i32.store offset=48
    local.get 2
    local.get 22
    local.get 0
    i32.load offset=52
    i32.add
    i32.store offset=52
    local.get 2
    local.get 19
    local.get 0
    i32.load offset=56
    i32.add
    i32.store offset=56
    local.get 2
    local.get 18
    local.get 0
    i32.load offset=60
    i32.add
    i32.store offset=60
    i32.const 0
    local.set 7
    loop  ;; label = @1
      local.get 1
      local.get 7
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      local.get 8
      i32.store8
      local.get 0
      i32.const 1
      i32.add
      local.get 8
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 0
      i32.const 2
      i32.add
      local.get 8
      i32.const 16
      i32.shr_u
      i32.store8
      local.get 0
      i32.const 3
      i32.add
      local.get 8
      i32.const 24
      i32.shr_u
      i32.store8
      local.get 7
      i32.const 1
      i32.add
      local.tee 7
      i32.const 16
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 8
        br 1 (;@1;)
      end
    end
    local.get 2
    i32.const 0
    i32.const 64
    i32.const 64
    i32.load
    call_indirect (type 0)
    drop
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  (func (;3;) (type 0) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.add
        i32.const 52
        i32.add
        local.set 4
        local.get 2
        i32.const 16
        local.get 3
        i32.sub
        local.tee 3
        i32.lt_u
        if  ;; label = @3
          local.get 4
          local.get 1
          local.get 2
          call 5
          local.get 0
          local.get 0
          i32.load offset=68
          local.get 2
          i32.add
          i32.store offset=68
          i32.const 0
          return
        end
        local.get 4
        local.get 1
        local.get 3
        call 5
        local.get 0
        i32.const 0
        i32.store offset=68
        local.get 0
        i32.const 1
        local.get 0
        i32.const 52
        i32.add
        i32.const 1
        call 4
        local.get 2
        local.get 3
        i32.sub
        local.set 2
      end
      local.get 2
      i32.const 16
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        local.get 2
        i32.const 4
        i32.shr_u
        local.get 1
        local.get 3
        i32.add
        i32.const 1
        call 4
        local.get 3
        local.get 2
        i32.const -16
        i32.and
        i32.add
        local.set 3
        local.get 2
        i32.const 15
        i32.and
      end
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.store offset=68
      local.get 0
      i32.const 52
      i32.add
      local.get 1
      local.get 3
      i32.add
      local.get 4
      call 5
    end
    i32.const 0
    return)
  (func (;4;) (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 48
    i32.add
    i32.load
    local.set 15
    local.get 0
    i32.const 44
    i32.add
    i32.load
    local.set 7
    local.get 0
    i32.const 40
    i32.add
    i32.load
    local.set 4
    local.get 0
    i32.const 36
    i32.add
    i32.load
    local.set 5
    local.get 0
    i32.load offset=32
    local.set 8
    local.get 1
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 10
      i32.const 2
      i32.shr_u
      local.get 10
      i32.add
      local.set 27
      local.get 0
      i32.load offset=8
      local.tee 21
      i32.const 2
      i32.shr_u
      local.get 21
      i32.add
      local.set 25
      local.get 0
      i32.load offset=12
      local.tee 22
      i32.const 2
      i32.shr_u
      local.get 22
      i32.add
      local.set 23
      local.get 22
      local.set 30
      local.get 21
      local.set 28
      local.get 10
      local.set 26
      local.get 0
      i32.load
      local.tee 22
      local.set 24
      i32.const 0
      local.set 21
      i32.const 0
      local.set 10
      loop  ;; label = @2
        local.get 7
        local.set 11
        local.get 4
        local.set 12
        local.get 5
        local.set 13
        local.get 8
        local.set 6
        local.get 2
        local.get 10
        i32.add
        i32.load8_u
        local.set 4
        local.get 2
        local.get 10
        i32.const 1
        i32.or
        i32.add
        i32.load8_u
        local.set 5
        local.get 5
        i32.const 24
        i32.shr_u
        local.set 8
        local.get 5
        i32.const 8
        i32.shl
        local.set 5
        local.get 4
        local.get 5
        i32.or
        local.set 7
        local.get 8
        local.set 4
        local.get 2
        local.get 10
        i32.const 2
        i32.or
        i32.add
        i32.load8_u
        local.set 8
        local.get 8
        i32.const 16
        i32.shr_u
        local.set 5
        local.get 8
        i32.const 16
        i32.shl
        local.set 8
        local.get 7
        local.get 8
        i32.or
        local.set 14
        local.get 4
        local.get 5
        i32.or
        local.set 4
        local.get 2
        local.get 10
        i32.const 3
        i32.or
        i32.add
        i32.load8_u
        local.set 5
        local.get 5
        i32.const 8
        i32.shr_u
        local.set 8
        local.get 5
        i32.const 24
        i32.shl
        local.set 16
        local.get 8
        local.set 5
        local.get 4
        local.get 5
        i32.or
        local.set 7
        local.get 6
        local.get 14
        local.get 16
        i32.or
        local.tee 9
        i32.add
        local.set 6
        local.get 7
        local.set 4
        local.get 6
        local.tee 17
        local.set 5
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 4
        end
        local.tee 4
        local.set 14
        i32.const 0
        local.set 8
        local.get 4
        local.set 4
        local.get 8
        local.tee 5
        local.set 6
        local.get 13
        local.get 4
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 2
        local.get 10
        i32.const 4
        i32.or
        i32.add
        i32.load8_u
        local.set 5
        local.get 2
        local.get 10
        i32.const 5
        i32.or
        i32.add
        i32.load8_u
        local.set 8
        local.get 8
        i32.const 24
        i32.shr_u
        local.set 4
        local.get 8
        i32.const 8
        i32.shl
        local.get 5
        i32.or
        local.set 13
        local.get 4
        local.set 5
        local.get 2
        local.get 10
        i32.const 6
        i32.or
        i32.add
        i32.load8_u
        local.set 4
        local.get 4
        i32.const 16
        i32.shr_u
        local.set 8
        local.get 4
        i32.const 16
        i32.shl
        local.set 16
        local.get 8
        local.set 4
        local.get 16
        local.get 13
        i32.or
        local.set 13
        local.get 4
        local.get 5
        i32.or
        local.set 5
        local.get 2
        local.get 10
        i32.const 7
        i32.or
        i32.add
        i32.load8_u
        local.set 8
        local.get 8
        i32.const 8
        i32.shr_u
        local.set 4
        local.get 8
        i32.const 24
        i32.shl
        local.set 8
        local.get 4
        local.get 5
        i32.or
        local.set 4
        local.get 7
        local.get 8
        local.get 13
        i32.or
        local.tee 9
        i32.add
        local.set 5
        local.get 4
        local.get 6
        i32.add
        local.set 7
        local.get 5
        local.tee 18
        local.set 4
        local.get 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.tee 7
        local.set 13
        local.get 4
        local.set 8
        i32.const 0
        local.set 4
        local.get 7
        local.set 6
        local.get 4
        local.set 5
        local.get 12
        local.get 6
        local.tee 9
        i32.add
        local.tee 6
        local.set 8
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.set 6
        local.get 2
        local.get 10
        i32.const 8
        i32.or
        i32.add
        i32.load8_u
        local.set 5
        local.get 2
        local.get 10
        i32.const 9
        i32.or
        i32.add
        i32.load8_u
        local.set 4
        local.get 4
        i32.const 24
        i32.shr_u
        local.set 7
        local.get 4
        i32.const 8
        i32.shl
        local.set 4
        local.get 5
        local.get 4
        i32.or
        local.set 12
        local.get 7
        local.set 5
        local.get 2
        local.get 10
        i32.const 10
        i32.or
        i32.add
        i32.load8_u
        local.set 7
        local.get 7
        i32.const 16
        i32.shr_u
        local.set 4
        local.get 7
        i32.const 16
        i32.shl
        local.set 7
        local.get 12
        local.get 7
        i32.or
        local.set 12
        local.get 4
        local.get 5
        i32.or
        local.set 5
        local.get 2
        local.get 10
        i32.const 11
        i32.or
        i32.add
        i32.load8_u
        local.set 4
        local.get 4
        i32.const 8
        i32.shr_u
        local.set 7
        local.get 4
        i32.const 24
        i32.shl
        local.set 16
        local.get 7
        local.set 4
        local.get 4
        local.get 5
        i32.or
        local.set 5
        local.get 8
        local.get 12
        local.get 16
        i32.or
        local.tee 9
        i32.add
        local.set 8
        local.get 5
        local.get 6
        i32.add
        local.set 6
        local.get 8
        local.tee 19
        local.set 4
        local.get 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.tee 6
        local.set 12
        i32.const 0
        local.set 7
        local.get 6
        local.set 6
        local.get 7
        local.tee 4
        local.set 8
        local.get 11
        local.get 6
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
        else
          local.get 8
        end
        local.set 8
        local.get 2
        local.get 10
        i32.const 12
        i32.or
        i32.add
        i32.load8_u
        local.set 4
        local.get 2
        local.get 10
        i32.const 13
        i32.or
        i32.add
        i32.load8_u
        local.set 7
        local.get 7
        i32.const 24
        i32.shr_u
        local.set 6
        local.get 7
        i32.const 8
        i32.shl
        local.set 7
        local.get 4
        local.get 7
        i32.or
        local.set 11
        local.get 6
        local.set 4
        local.get 2
        local.get 10
        i32.const 14
        i32.or
        i32.add
        i32.load8_u
        local.set 6
        local.get 6
        i32.const 16
        i32.shr_u
        local.set 7
        local.get 6
        i32.const 16
        i32.shl
        local.set 16
        local.get 7
        local.set 6
        local.get 11
        local.get 16
        i32.or
        local.set 11
        local.get 4
        local.get 6
        i32.or
        local.set 4
        local.get 2
        local.get 10
        i32.const 15
        i32.or
        i32.add
        i32.load8_u
        local.set 7
        local.get 7
        i32.const 8
        i32.shr_u
        local.set 6
        local.get 7
        i32.const 24
        i32.shl
        local.set 7
        local.get 4
        local.get 6
        i32.or
        local.set 6
        local.get 5
        local.get 11
        local.get 7
        i32.or
        local.tee 9
        i32.add
        local.set 4
        local.get 6
        local.get 8
        i32.add
        local.set 5
        local.get 4
        local.tee 20
        local.set 6
        local.get 4
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.tee 5
        local.set 11
        local.get 6
        local.set 7
        i32.const 0
        local.set 6
        local.get 5
        local.set 4
        local.get 4
        local.get 3
        local.get 15
        i32.add
        i32.add
        local.tee 7
        local.get 22
        i32.mul
        local.set 31
        local.get 18
        i32.const 0
        local.tee 13
        local.get 28
        i32.const 0
        call 18
        local.set 8
        global.get 8
        local.set 5
        local.get 17
        i32.const 0
        local.tee 14
        local.get 30
        i32.const 0
        call 18
        local.set 15
        global.get 8
        local.set 6
        local.get 5
        local.get 6
        i32.add
        local.set 4
        local.get 8
        local.get 15
        local.tee 9
        i32.add
        local.tee 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
        else
          local.get 4
        end
        local.set 4
        local.get 8
        local.set 6
        local.get 19
        i32.const 0
        local.tee 12
        local.get 26
        i32.const 0
        call 18
        local.set 15
        global.get 8
        local.set 5
        local.get 4
        local.get 5
        i32.add
        local.set 8
        local.get 6
        local.get 15
        local.tee 9
        i32.add
        local.tee 6
        local.set 5
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 1
          i32.add
        else
          local.get 8
        end
        local.set 4
        local.get 20
        i32.const 0
        local.tee 11
        local.get 24
        i32.const 0
        call 18
        local.set 8
        local.get 4
        global.get 8
        i32.add
        local.set 6
        local.get 5
        local.get 8
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 5
        local.set 4
        local.get 7
        local.tee 29
        i32.const 0
        local.get 23
        i32.const 0
        call 18
        local.set 7
        local.get 6
        global.get 8
        i32.add
        local.set 5
        local.get 4
        local.get 7
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.set 5
        local.get 7
        local.set 32
        local.get 5
        local.set 15
        local.get 18
        local.get 13
        local.get 26
        i32.const 0
        call 18
        local.set 6
        global.get 8
        local.set 5
        local.get 17
        local.get 14
        local.get 28
        i32.const 0
        call 18
        local.set 8
        global.get 8
        local.set 4
        local.get 4
        local.get 5
        i32.add
        local.set 7
        local.get 6
        local.get 8
        local.tee 9
        i32.add
        local.tee 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.set 7
        local.get 8
        local.set 4
        local.get 19
        local.get 12
        local.get 24
        i32.const 0
        call 18
        local.set 5
        global.get 8
        local.set 6
        local.get 6
        local.get 7
        i32.add
        local.set 8
        local.get 4
        local.get 5
        local.tee 9
        i32.add
        local.tee 4
        local.set 6
        local.get 4
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 1
          i32.add
        else
          local.get 8
        end
        local.set 8
        local.get 20
        local.get 11
        local.get 23
        i32.const 0
        call 18
        local.set 7
        global.get 8
        local.set 5
        local.get 5
        local.get 8
        i32.add
        local.set 4
        local.get 6
        local.get 7
        local.tee 9
        i32.add
        local.tee 6
        local.set 5
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
        else
          local.get 4
        end
        local.set 4
        local.get 25
        i32.const 0
        local.get 29
        i32.const 0
        call 18
        local.set 7
        local.get 4
        global.get 8
        i32.add
        local.set 6
        local.get 5
        local.get 7
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 5
        local.set 33
        local.get 6
        local.set 16
        local.get 18
        local.get 13
        local.get 24
        i32.const 0
        call 18
        local.set 4
        global.get 8
        local.set 6
        local.get 17
        local.get 14
        local.get 26
        i32.const 0
        call 18
        local.set 7
        local.get 6
        global.get 8
        i32.add
        local.set 5
        local.get 4
        local.get 7
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.set 5
        local.get 7
        local.set 6
        local.get 19
        local.get 12
        local.get 23
        i32.const 0
        call 18
        local.set 8
        global.get 8
        local.set 4
        local.get 4
        local.get 5
        i32.add
        local.set 7
        local.get 6
        local.get 8
        local.tee 9
        i32.add
        local.tee 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.set 7
        local.get 8
        local.set 4
        local.get 20
        local.get 11
        local.get 25
        i32.const 0
        call 18
        local.set 5
        global.get 8
        local.set 6
        local.get 6
        local.get 7
        i32.add
        local.set 8
        local.get 4
        local.get 5
        local.tee 9
        i32.add
        local.tee 4
        local.set 34
        local.get 4
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 1
          i32.add
        else
          local.get 8
        end
        local.set 8
        local.get 18
        local.get 13
        local.get 23
        i32.const 0
        call 18
        local.set 6
        global.get 8
        local.set 4
        local.get 17
        local.get 14
        local.get 24
        i32.const 0
        call 18
        local.set 7
        global.get 8
        local.set 5
        local.get 4
        local.get 5
        i32.add
        local.set 4
        local.get 6
        local.get 7
        local.tee 9
        i32.add
        local.tee 6
        local.set 5
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
        else
          local.get 4
        end
        local.set 4
        local.get 19
        local.get 12
        local.get 25
        i32.const 0
        call 18
        local.set 7
        local.get 4
        global.get 8
        i32.add
        local.set 6
        local.get 5
        local.get 7
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 5
        local.set 4
        local.get 20
        local.get 11
        local.get 27
        i32.const 0
        call 18
        local.set 7
        local.get 6
        global.get 8
        i32.add
        local.set 5
        local.get 4
        local.get 7
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.set 5
        local.get 7
        local.set 18
        local.get 5
        local.set 13
        local.get 7
        local.set 6
        i32.const 0
        local.set 4
        local.get 5
        local.set 6
        local.get 4
        local.get 8
        i32.add
        local.set 7
        local.get 34
        local.get 6
        local.tee 9
        i32.add
        local.tee 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.set 7
        local.get 8
        local.set 4
        local.get 27
        i32.const 0
        local.get 29
        i32.const 0
        call 18
        local.set 6
        global.get 8
        local.set 5
        local.get 5
        local.get 7
        i32.add
        local.set 8
        local.get 4
        local.get 6
        local.tee 9
        i32.add
        local.tee 6
        local.tee 17
        local.set 4
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 1
          i32.add
        else
          local.get 8
        end
        local.tee 8
        local.set 14
        local.get 4
        local.set 7
        i32.const 0
        local.set 4
        local.get 8
        local.set 5
        local.get 4
        local.get 16
        i32.add
        local.set 6
        local.get 33
        local.get 5
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 5
        local.set 19
        local.get 6
        local.set 12
        local.get 5
        local.set 4
        i32.const 0
        local.set 8
        local.get 6
        local.set 6
        local.get 8
        local.set 4
        local.get 4
        local.get 15
        i32.add
        local.set 5
        local.get 32
        local.get 6
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.set 5
        local.get 7
        local.set 20
        local.get 5
        local.set 11
        local.get 7
        local.set 8
        i32.const 0
        local.set 6
        local.get 5
        local.set 4
        local.get 4
        local.get 31
        i32.add
        local.tee 7
        i32.const 3
        i32.and
        local.set 15
        local.get 20
        local.set 16
        i32.const 0
        local.set 11
        local.get 19
        local.set 12
        local.get 17
        local.set 6
        local.get 7
        i32.const -4
        i32.and
        local.set 8
        i32.const 0
        local.set 5
        local.get 7
        i32.const 2
        i32.shr_u
        local.get 18
        local.tee 9
        i32.add
        local.set 4
        local.get 5
        local.set 7
        local.get 4
        local.set 13
        local.get 4
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.set 4
        local.get 8
        local.get 13
        local.tee 9
        i32.add
        local.tee 5
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
        else
          local.get 4
        end
        local.set 4
        local.get 5
        local.set 18
        local.get 6
        local.get 4
        local.set 13
        local.get 5
        local.set 7
        i32.const 0
        local.set 8
        local.get 4
        local.tee 9
        i32.add
        local.set 6
        local.get 8
        local.get 11
        i32.add
        local.set 5
        local.get 6
        local.tee 17
        local.set 4
        local.get 6
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.add
        else
          local.get 5
        end
        local.tee 5
        local.set 14
        local.get 4
        local.set 8
        i32.const 0
        local.set 4
        local.get 5
        local.set 5
        local.get 4
        local.get 11
        i32.add
        local.set 6
        local.get 12
        local.get 5
        local.tee 9
        i32.add
        local.tee 7
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
        else
          local.get 6
        end
        local.set 6
        local.get 7
        local.set 19
        local.get 6
        local.set 12
        local.get 7
        local.set 4
        i32.const 0
        local.set 5
        local.get 6
        local.set 6
        local.get 5
        local.set 4
        local.get 4
        local.get 11
        i32.add
        local.set 7
        local.get 16
        local.get 6
        local.tee 9
        i32.add
        local.tee 8
        local.get 9
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
        else
          local.get 7
        end
        local.set 7
        local.get 8
        local.set 20
        local.get 7
        local.set 11
        local.get 8
        local.set 5
        i32.const 0
        local.set 6
        local.get 7
        local.set 4
        local.get 4
        local.get 15
        i32.add
        local.set 15
        local.get 18
        local.set 8
        local.get 17
        local.set 5
        local.get 19
        local.set 4
        local.get 11
        local.set 6
        local.get 20
        local.set 7
        local.get 10
        i32.const 16
        i32.add
        local.set 10
        local.get 21
        i32.const 1
        i32.add
        local.tee 21
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 20
    else
      local.get 7
    end
    local.set 7
    local.get 0
    local.get 15
    i32.store offset=48
    local.get 0
    local.get 7
    i32.store offset=44
    local.get 0
    local.get 4
    i32.store offset=40
    local.get 0
    local.get 5
    i32.store offset=36
    local.get 0
    local.get 8
    i32.store offset=32)
  (func (;5;) (type 7) (param i32 i32 i32)
    (local i32 i32)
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
        local.tee 0
        i32.const 64
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.const -64
        i32.add
        local.tee 4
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
          local.get 4
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      i32.le_u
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
        local.get 0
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
    end)
  (func (;6;) (type 3) (result i32)
    i32.const 192
    return)
  (func (;7;) (type 0) (param i32 i32 i32) (result i32)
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
      call 18
      local.set 5
      global.get 8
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
  (func (;8;) (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 156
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
        i32.const 156
        local.get 3
        i32.store
        local.get 1
        br 1 (;@1;)
      end
      i32.const 192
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
          i32.const 1232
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
          i32.const 1232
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
      i32.const 208
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      i32.const 216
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
      i32.const 1240
      i32.load
      local.set 2
      i32.const 1244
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
      i32.const 1240
      local.get 2
      local.get 1
      i32.or
      i32.store
      i32.const 1244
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
  (func (;9;) (type 0) (param i32 i32 i32) (result i32)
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
          i32.const 208
          i32.add
          i32.store offset=4
          local.get 5
          local.get 3
          i32.const 216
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
          i32.const 1240
          i32.load
          local.set 3
          i32.const 1244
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
          i32.const 1240
          local.get 3
          local.get 4
          i32.or
          i32.store
          i32.const 1244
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
  (func (;10;) (type 1) (param i32) (result i32)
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
            i32.const 1244
            i32.load
            local.tee 2
            local.set 6
            i32.const 1240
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
                    call 17
                    local.tee 10
                    local.set 7
                    global.get 8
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
                      i32.const 216
                      i32.add
                      i32.load
                      local.tee 1
                      local.get 2
                      i32.const 208
                      i32.add
                      local.tee 4
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        local.get 9
                        local.get 0
                        call 9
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
                        i32.const 212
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
                      i32.const 1240
                      i32.load
                      local.set 2
                      i32.const 1244
                      i32.load
                      local.set 3
                      i32.const -2
                      i32.const -1
                      local.get 8
                      i32.const 0
                      call 20
                      local.set 1
                      global.get 8
                      local.set 4
                      i32.const 1240
                      local.get 2
                      local.get 1
                      i32.and
                      i32.store
                      i32.const 1244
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
                  i32.const 1244
                  i32.load
                  local.set 6
                  i32.const 1240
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
                  i32.const 216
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
                    i32.const 208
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
                      call 9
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
                  call 8
                  br_if 2 (;@5;)
                  local.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 1
                  local.get 4
                  i32.const 4
                  i32.shl
                  i32.const 208
                  i32.add
                  local.tee 2
                  i32.eq
                  br_if 5 (;@2;)
                  loop  ;; label = @8
                    local.get 1
                    local.get 9
                    local.get 0
                    call 9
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
              call 8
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
  (func (;11;) (type 3) (result i32)
    global.get 0
    return)
  (func (;12;) (type 8) (param i32)
    local.get 0
    global.set 0)
  (func (;13;) (type 1) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0
    return)
  (func (;14;) (type 1) (param i32) (result i32)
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
  (func (;15;) (type 1) (param i32) (result i32)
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
  (func (;16;) (type 2) (param i32 i32 i32 i32) (result i32)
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
    global.set 8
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
  (func (;17;) (type 4) (param i32 i32) (result i32)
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
      global.set 8
      local.get 2
      return
    end
    i32.const 0
    global.set 8
    i32.const 64
    return)
  (func (;18;) (type 2) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call 16
    local.set 3
    local.get 3
    return)
  (func (;19;) (type 4) (param i32 i32) (result i32)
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
  (func (;20;) (type 2) (param i32 i32 i32 i32) (result i32)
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
    global.set 8
    local.get 0
    local.get 9
    i32.or
    return)
  (table (;0;) 2 2 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 9440))
  (global (;1;) i32 (i32.const 80))
  (global (;2;) i32 (i32.const 144))
  (global (;3;) i32 (i32.const 112))
  (global (;4;) i32 (i32.const 160))
  (global (;5;) i32 (i32.const 9440))
  (global (;6;) (mut i32) (i32.const 0))
  (global (;7;) (mut i32) (i32.const 0))
  (global (;8;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "key" (global 1))
  (export "nonce" (global 2))
  (export "in" (global 3))
  (export "out" (global 4))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 6))
  (export "htonl" (func 14))
  (export "htons" (func 15))
  (export "ntohs" (func 15))
  (export "malloc" (func 10))
  (export "__heap_base" (global 5))
  (export "stackSave" (func 11))
  (export "stackRestore" (func 12))
  (export "stackAlloc" (func 13))
  (elem (;0;) (i32.const 1) func 7)
  (data (;0;) (i32.const 64) "\01")
  (data (;1;) (i32.const 80) "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\c0\ff\ee\11\de\ad\be\ef\de\ad\be\ef\de\ad\be\ef\e0$"))
