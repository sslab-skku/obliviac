(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;3;) (func (result i32)))
  (type (;4;) (func (param i32 i32) (result i32)))
  (type (;5;) (func (param i32 i32)))
  (type (;6;) (func (param i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        global.get 0
        i32.const 96
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 8
        i32.add
        local.tee 4
        i32.const 0
        i32.const 88
        call 3
        drop
        local.get 6
        i32.const 24
        i32.add
        local.tee 3
        i32.const -1732584194
        i32.store
        local.get 3
        i32.const 271733878
        i32.store offset=4
        local.get 6
        local.tee 3
        i32.const 1732584193
        i32.store offset=16
        local.get 3
        i32.const -271733879
        i32.store offset=20
        local.get 3
        i32.const 32
        i32.store offset=8
        i32.const 80
        local.set 2
        local.get 3
        i32.const 32
        i32.add
        local.tee 1
        i32.const 32
        i32.add
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 80
            i32.xor
            i32.const 3
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 3
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 1
                local.get 2
                i32.load8_u
                i32.store8
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.const 3
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                local.get 3
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 4
              i32.sub
              local.tee 5
              local.get 1
              i32.lt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 1
                local.get 2
                i32.load8_u
                i32.store8
                local.get 1
                local.get 2
                i32.load8_u offset=1
                i32.store8 offset=1
                local.get 1
                local.get 2
                i32.load8_u offset=2
                i32.store8 offset=2
                local.get 1
                local.get 2
                i32.load8_u offset=3
                i32.store8 offset=3
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 1
                i32.const 4
                i32.add
                local.tee 1
                local.get 5
                i32.le_u
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 3
            i32.const -4
            i32.and
            local.tee 5
            i32.const 64
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i32.const -64
            i32.add
            local.tee 7
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.load
              i32.store
              local.get 1
              local.get 2
              i32.load offset=4
              i32.store offset=4
              local.get 1
              local.get 2
              i32.load offset=8
              i32.store offset=8
              local.get 1
              local.get 2
              i32.load offset=12
              i32.store offset=12
              local.get 1
              local.get 2
              i32.load offset=16
              i32.store offset=16
              local.get 1
              local.get 2
              i32.load offset=20
              i32.store offset=20
              local.get 1
              local.get 2
              i32.load offset=24
              i32.store offset=24
              local.get 1
              local.get 2
              i32.load offset=28
              i32.store offset=28
              local.get 1
              local.get 2
              i32.load offset=32
              i32.store offset=32
              local.get 1
              local.get 2
              i32.load offset=36
              i32.store offset=36
              local.get 1
              local.get 2
              i32.load offset=40
              i32.store offset=40
              local.get 1
              local.get 2
              i32.load offset=44
              i32.store offset=44
              local.get 1
              local.get 2
              i32.load offset=48
              i32.store offset=48
              local.get 1
              local.get 2
              i32.load offset=52
              i32.store offset=52
              local.get 1
              local.get 2
              i32.load offset=56
              i32.store offset=56
              local.get 1
              local.get 2
              i32.load offset=60
              i32.store offset=60
              local.get 2
              i32.const -64
              i32.sub
              local.set 2
              local.get 1
              i32.const -64
              i32.sub
              local.tee 1
              local.get 7
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 5
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.load
            i32.store
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 3
        i32.lt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.load8_u
            i32.store8
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 24
        i32.add
        local.tee 1
        local.get 4
        i32.load
        local.tee 2
        i32.const 63
        i32.and
        local.tee 3
        i32.add
        i32.const 128
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.const 55
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.add
            i32.const 24
            i32.add
            i32.const 0
            i32.const 55
            local.get 3
            i32.sub
            call 3
            drop
            br 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.add
          i32.const 24
          i32.add
          i32.const 0
          local.get 3
          i32.const 63
          i32.xor
          call 3
          drop
          local.get 4
          local.get 1
          call 1
          local.get 1
          i32.const 48
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 40
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 32
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 24
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 16
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 8
          i32.add
          local.tee 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 4
          i32.load
          local.set 2
        end
        local.get 4
        i32.const 83
        i32.add
        local.get 2
        i32.const 21
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 82
        i32.add
        local.get 2
        i32.const 13
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 81
        i32.add
        local.get 2
        i32.const 5
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 80
        i32.add
        local.get 2
        i32.const 3
        i32.shl
        i32.store8
        local.get 4
        i32.const 87
        i32.add
        local.get 4
        i32.load offset=4
        local.tee 3
        i32.const 21
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 86
        i32.add
        local.get 3
        i32.const 13
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 85
        i32.add
        local.get 3
        i32.const 5
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 84
        i32.add
        local.get 3
        i32.const 3
        i32.shl
        local.get 2
        i32.const 29
        i32.shr_u
        i32.or
        i32.store8
        local.get 4
        local.get 1
        call 1
        i32.const 128
        local.get 4
        i32.load offset=8
        i32.store8
        i32.const 129
        local.get 4
        i32.load offset=8
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 130
        local.get 4
        i32.const 10
        i32.add
        i32.load16_u
        i32.store8
        i32.const 131
        local.get 4
        i32.const 11
        i32.add
        i32.load8_u
        i32.store8
        i32.const 132
        local.get 4
        i32.const 12
        i32.add
        local.tee 1
        i32.load
        i32.store8
        i32.const 133
        local.get 1
        i32.load
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 134
        local.get 4
        i32.const 14
        i32.add
        i32.load16_u
        i32.store8
        i32.const 135
        local.get 4
        i32.const 15
        i32.add
        i32.load8_u
        i32.store8
        i32.const 136
        local.get 4
        i32.const 16
        i32.add
        local.tee 1
        i32.load
        i32.store8
        i32.const 137
        local.get 1
        i32.load
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 138
        local.get 4
        i32.const 18
        i32.add
        i32.load16_u
        i32.store8
        i32.const 139
        local.get 4
        i32.const 19
        i32.add
        i32.load8_u
        i32.store8
        i32.const 140
        local.get 4
        i32.const 20
        i32.add
        local.tee 1
        i32.load
        i32.store8
        i32.const 141
        local.get 1
        i32.load
        i32.const 8
        i32.shr_u
        i32.store8
        i32.const 142
        local.get 4
        i32.const 22
        i32.add
        i32.load16_u
        i32.store8
        i32.const 143
        local.get 4
        i32.const 23
        i32.add
        i32.load8_u
        i32.store8
        local.get 4
        i32.const 0
        i32.const 88
        i32.const 64
        i32.load
        call_indirect (type 1)
        drop
        local.get 6
        i32.const 96
        i32.add
        global.set 0
        local.get 0
        i32.const 1
        i32.gt_s
        local.set 4
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        local.get 4
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    return)
  (func (;1;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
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
    local.get 1
    i32.load8_u offset=3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 8
    i32.store
    local.get 6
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
    local.tee 9
    i32.store offset=4
    local.get 6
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
    local.tee 10
    i32.store offset=8
    local.get 6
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
    local.tee 11
    i32.store offset=12
    local.get 6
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
    local.tee 12
    i32.store offset=16
    local.get 6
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
    local.tee 13
    i32.store offset=20
    local.get 6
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
    local.tee 14
    i32.store offset=24
    local.get 6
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
    local.tee 15
    i32.store offset=28
    local.get 6
    local.get 1
    i32.load8_u offset=32
    local.get 1
    i32.load8_u offset=33
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=34
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=35
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 16
    i32.store offset=32
    local.get 6
    local.get 1
    i32.load8_u offset=36
    local.get 1
    i32.load8_u offset=37
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=38
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=39
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 17
    i32.store offset=36
    local.get 6
    local.get 1
    i32.load8_u offset=40
    local.get 1
    i32.load8_u offset=41
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=42
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=43
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 18
    i32.store offset=40
    local.get 6
    local.get 1
    i32.load8_u offset=44
    local.get 1
    i32.load8_u offset=45
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=46
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=47
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 19
    i32.store offset=44
    local.get 6
    local.get 1
    i32.load8_u offset=48
    local.get 1
    i32.load8_u offset=49
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=50
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=51
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 20
    i32.store offset=48
    local.get 6
    local.get 1
    i32.load8_u offset=52
    local.get 1
    i32.load8_u offset=53
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=54
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=55
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 21
    i32.store offset=52
    local.get 6
    local.get 1
    i32.load8_u offset=56
    local.get 1
    i32.load8_u offset=57
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=58
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=59
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 22
    i32.store offset=56
    local.get 6
    local.get 1
    i32.load8_u offset=60
    local.get 1
    i32.load8_u offset=61
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.load8_u offset=62
    i32.const 16
    i32.shl
    local.get 1
    i32.load8_u offset=63
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.tee 23
    i32.store offset=60
    local.get 21
    local.get 17
    local.get 13
    local.get 9
    local.get 20
    local.get 16
    local.get 12
    local.get 8
    local.get 0
    i32.load offset=8
    local.tee 26
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.tee 27
    i32.load
    local.tee 1
    local.get 0
    i32.const 20
    i32.add
    local.tee 28
    i32.load
    local.tee 25
    local.get 0
    i32.const 16
    i32.add
    local.tee 29
    i32.load
    local.tee 24
    i32.xor
    i32.and
    local.get 25
    i32.xor
    i32.add
    i32.const 680876936
    i32.sub
    i32.const 7
    call 15
    local.get 1
    i32.add
    local.tee 3
    i32.add
    local.get 1
    local.get 11
    i32.add
    local.get 10
    local.get 24
    i32.add
    local.get 9
    local.get 25
    i32.add
    local.get 3
    local.get 1
    local.get 24
    i32.xor
    i32.and
    local.get 24
    i32.xor
    i32.add
    i32.const 389564586
    i32.sub
    i32.const 12
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 1
    local.get 3
    i32.xor
    i32.and
    local.get 1
    i32.xor
    i32.add
    i32.const 606105819
    i32.add
    i32.const 17
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    local.get 3
    i32.xor
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1044525330
    i32.sub
    i32.const 22
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 2
    local.get 4
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 176418897
    i32.sub
    i32.const 7
    call 15
    local.get 3
    i32.add
    local.tee 5
    i32.add
    local.get 3
    local.get 15
    i32.add
    local.get 4
    local.get 14
    i32.add
    local.get 2
    local.get 13
    i32.add
    local.get 5
    local.get 3
    local.get 4
    i32.xor
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 1200080426
    i32.add
    i32.const 12
    call 15
    local.get 5
    i32.add
    local.tee 2
    local.get 3
    local.get 5
    i32.xor
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1473231341
    i32.sub
    i32.const 17
    call 15
    local.get 2
    i32.add
    local.tee 3
    local.get 2
    local.get 5
    i32.xor
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 45705983
    i32.sub
    i32.const 22
    call 15
    local.get 3
    i32.add
    local.tee 4
    local.get 2
    local.get 3
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1770035416
    i32.add
    i32.const 7
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 19
    i32.add
    local.get 3
    local.get 18
    i32.add
    local.get 2
    local.get 17
    i32.add
    local.get 5
    local.get 3
    local.get 4
    i32.xor
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1958414417
    i32.sub
    i32.const 12
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 4
    local.get 5
    i32.xor
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 42063
    i32.sub
    i32.const 17
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 3
    local.get 5
    i32.xor
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 1990404162
    i32.sub
    i32.const 22
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    local.get 3
    i32.xor
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1804603682
    i32.add
    i32.const 7
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 23
    i32.add
    local.get 2
    local.get 22
    i32.add
    local.get 3
    local.get 21
    i32.add
    local.get 5
    local.get 2
    local.get 4
    i32.xor
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 40341101
    i32.sub
    i32.const 12
    call 15
    local.get 5
    i32.add
    local.tee 7
    local.get 4
    local.get 5
    i32.xor
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 1502002290
    i32.sub
    i32.const 17
    call 15
    local.get 7
    i32.add
    local.tee 3
    local.get 5
    local.get 7
    i32.xor
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 1236535329
    i32.add
    i32.const 22
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 3
    i32.xor
    local.get 7
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 165796510
    i32.sub
    i32.const 5
    call 15
    local.get 2
    i32.add
    local.tee 4
    i32.add
    local.get 2
    local.get 8
    i32.add
    local.get 3
    local.get 19
    i32.add
    local.get 7
    local.get 14
    i32.add
    local.get 2
    local.get 4
    i32.xor
    local.get 3
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1069501632
    i32.sub
    i32.const 9
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 4
    i32.xor
    local.get 2
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 643717713
    i32.add
    i32.const 14
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 3
    i32.xor
    local.get 4
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 373897302
    i32.sub
    i32.const 20
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    i32.xor
    local.get 3
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 701558691
    i32.sub
    i32.const 5
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 12
    i32.add
    local.get 2
    local.get 23
    i32.add
    local.get 3
    local.get 18
    i32.add
    local.get 4
    local.get 5
    i32.xor
    local.get 2
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 38016083
    i32.add
    i32.const 9
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 5
    i32.xor
    local.get 4
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 660478335
    i32.sub
    i32.const 14
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 3
    i32.xor
    local.get 5
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 405537848
    i32.sub
    i32.const 20
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    i32.xor
    local.get 3
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 568446438
    i32.add
    i32.const 5
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 16
    i32.add
    local.get 2
    local.get 11
    i32.add
    local.get 3
    local.get 22
    i32.add
    local.get 4
    local.get 5
    i32.xor
    local.get 2
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 1019803690
    i32.sub
    i32.const 9
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 5
    i32.xor
    local.get 4
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 187363961
    i32.sub
    i32.const 14
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 3
    i32.xor
    local.get 5
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1163531501
    i32.add
    i32.const 20
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    i32.xor
    local.get 3
    i32.and
    local.get 2
    i32.xor
    i32.add
    i32.const 1444681467
    i32.sub
    i32.const 5
    call 15
    local.get 4
    i32.add
    local.set 5
    local.get 2
    local.get 15
    i32.add
    local.get 3
    local.get 10
    i32.add
    local.get 4
    local.get 5
    i32.xor
    local.get 2
    i32.and
    local.get 4
    i32.xor
    i32.add
    i32.const 51403784
    i32.sub
    i32.const 9
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 5
    i32.xor
    local.get 4
    i32.and
    local.get 5
    i32.xor
    i32.add
    i32.const 1735328473
    i32.add
    i32.const 14
    call 15
    local.get 3
    i32.add
    local.tee 7
    local.get 3
    i32.xor
    local.set 2
    local.get 11
    local.get 15
    local.get 7
    local.get 19
    i32.add
    local.get 3
    local.get 16
    i32.add
    local.get 5
    local.get 13
    i32.add
    local.get 2
    local.get 4
    local.get 20
    i32.add
    local.get 2
    local.get 5
    i32.and
    local.get 3
    i32.xor
    i32.add
    i32.const 1926607734
    i32.sub
    i32.const 20
    call 15
    local.get 7
    i32.add
    local.tee 2
    i32.xor
    i32.add
    i32.const 378558
    i32.sub
    i32.const 4
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    local.get 7
    i32.xor
    i32.xor
    i32.add
    i32.const 2022574463
    i32.sub
    i32.const 11
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 2
    local.get 4
    i32.xor
    i32.xor
    i32.add
    i32.const 1839030562
    i32.add
    i32.const 16
    call 15
    local.get 3
    i32.add
    local.tee 5
    i32.add
    local.get 3
    local.get 12
    i32.add
    local.get 4
    local.get 9
    i32.add
    local.get 2
    local.get 22
    i32.add
    local.get 3
    local.get 4
    i32.xor
    local.get 5
    i32.xor
    i32.add
    i32.const 35309556
    i32.sub
    i32.const 23
    call 15
    local.get 5
    i32.add
    local.tee 2
    local.get 3
    local.get 5
    i32.xor
    i32.xor
    i32.add
    i32.const 1530992060
    i32.sub
    i32.const 4
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    local.get 5
    i32.xor
    i32.xor
    i32.add
    i32.const 1272893353
    i32.add
    i32.const 11
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 2
    local.get 4
    i32.xor
    i32.xor
    i32.add
    i32.const 155497632
    i32.sub
    i32.const 16
    call 15
    local.get 3
    i32.add
    local.tee 5
    i32.add
    local.get 3
    local.get 8
    i32.add
    local.get 4
    local.get 21
    i32.add
    local.get 2
    local.get 18
    i32.add
    local.get 3
    local.get 4
    i32.xor
    local.get 5
    i32.xor
    i32.add
    i32.const 1094730640
    i32.sub
    i32.const 23
    call 15
    local.get 5
    i32.add
    local.tee 2
    local.get 3
    local.get 5
    i32.xor
    i32.xor
    i32.add
    i32.const 681279174
    i32.add
    i32.const 4
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 2
    local.get 5
    i32.xor
    i32.xor
    i32.add
    i32.const 358537222
    i32.sub
    i32.const 11
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 2
    local.get 4
    i32.xor
    i32.xor
    i32.add
    i32.const 722521979
    i32.sub
    i32.const 16
    call 15
    local.get 3
    i32.add
    local.set 5
    local.get 8
    local.get 4
    local.get 17
    i32.add
    local.get 2
    local.get 14
    i32.add
    local.get 3
    local.get 4
    i32.xor
    local.get 5
    i32.xor
    i32.add
    i32.const 76029189
    i32.add
    i32.const 23
    call 15
    local.get 5
    i32.add
    local.tee 2
    local.get 3
    local.get 5
    i32.xor
    i32.xor
    i32.add
    i32.const 640364487
    i32.sub
    i32.const 4
    call 15
    local.get 2
    i32.add
    local.tee 4
    i32.add
    local.set 7
    local.get 2
    local.get 10
    i32.add
    local.set 8
    local.get 5
    local.get 23
    i32.add
    local.get 3
    local.get 20
    i32.add
    local.get 2
    local.get 5
    i32.xor
    local.get 4
    i32.xor
    i32.add
    i32.const 421815835
    i32.sub
    i32.const 11
    call 15
    local.get 4
    i32.add
    local.tee 3
    local.get 2
    local.get 4
    i32.xor
    i32.xor
    i32.add
    i32.const 530742520
    i32.add
    i32.const 16
    call 15
    local.get 3
    i32.add
    local.set 2
    local.get 6
    local.get 12
    local.get 16
    local.get 20
    local.get 2
    local.get 2
    local.get 3
    local.get 4
    i32.xor
    i32.xor
    local.get 8
    i32.add
    i32.const 995338651
    i32.sub
    i32.const 23
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    i32.xor
    local.get 7
    i32.add
    i32.const 198630844
    i32.sub
    i32.const 6
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 13
    i32.add
    local.get 2
    local.get 22
    i32.add
    local.get 3
    local.get 15
    i32.add
    local.get 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 4
    i32.xor
    i32.add
    i32.const 1126891415
    i32.add
    i32.const 10
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 4
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 1416354905
    i32.sub
    i32.const 15
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 57434055
    i32.sub
    i32.const 21
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1700485571
    i32.add
    i32.const 6
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 9
    i32.add
    local.get 2
    local.get 18
    i32.add
    local.get 3
    local.get 11
    i32.add
    local.get 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 4
    i32.xor
    i32.add
    i32.const 1894986606
    i32.sub
    i32.const 10
    call 15
    local.get 5
    i32.add
    local.tee 3
    local.get 4
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 1051523
    i32.sub
    i32.const 15
    call 15
    local.get 3
    i32.add
    local.tee 2
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 2054922799
    i32.sub
    i32.const 21
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1873313359
    i32.add
    i32.const 6
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.add
    local.get 4
    local.get 21
    i32.add
    local.get 2
    local.get 14
    i32.add
    local.get 3
    local.get 23
    i32.add
    local.get 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 4
    i32.xor
    i32.add
    i32.const 30611744
    i32.sub
    i32.const 10
    call 15
    local.get 5
    i32.add
    local.tee 2
    local.get 4
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 1560198380
    i32.sub
    i32.const 15
    call 15
    local.get 2
    i32.add
    local.tee 4
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 1309151649
    i32.add
    i32.const 21
    call 15
    local.get 4
    i32.add
    local.tee 5
    local.get 2
    i32.const -1
    i32.xor
    i32.or
    local.get 4
    i32.xor
    i32.add
    i32.const 145523070
    i32.sub
    i32.const 6
    call 15
    local.get 5
    i32.add
    local.tee 3
    i32.store offset=64
    local.get 6
    local.get 2
    local.get 19
    i32.add
    local.get 3
    local.get 4
    i32.const -1
    i32.xor
    i32.or
    local.get 5
    i32.xor
    i32.add
    i32.const 1120210379
    i32.sub
    i32.const 10
    call 15
    local.get 3
    i32.add
    local.tee 2
    i32.store offset=76
    local.get 6
    local.get 4
    local.get 10
    i32.add
    local.get 2
    local.get 5
    i32.const -1
    i32.xor
    i32.or
    local.get 3
    i32.xor
    i32.add
    i32.const 718787259
    i32.add
    i32.const 15
    call 15
    local.get 2
    i32.add
    local.tee 4
    i32.store offset=72
    local.get 6
    local.get 5
    local.get 17
    i32.add
    local.get 4
    local.get 3
    i32.const -1
    i32.xor
    i32.or
    local.get 2
    i32.xor
    i32.add
    i32.const 343485551
    i32.sub
    i32.const 21
    call 15
    local.get 4
    i32.add
    local.tee 5
    i32.store offset=68
    local.get 28
    local.get 2
    local.get 25
    i32.add
    i32.store
    local.get 29
    local.get 4
    local.get 24
    i32.add
    i32.store
    local.get 0
    local.get 3
    local.get 26
    i32.add
    i32.store offset=8
    local.get 27
    local.get 1
    local.get 5
    i32.add
    i32.store
    local.get 6
    i32.const 0
    i32.const 80
    i32.const 64
    i32.load
    call_indirect (type 1)
    drop
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  (func (;2;) (type 3) (result i32)
    i32.const 144
    return)
  (func (;3;) (type 1) (param i32 i32 i32) (result i32)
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
      call 14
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
  (func (;4;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 112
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
        i32.const 112
        local.get 3
        i32.store
        local.get 1
        br 1 (;@1;)
      end
      i32.const 144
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
          i32.const 1184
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
          i32.const 1184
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
      i32.const 160
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      i32.const 168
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
      i32.const 1192
      i32.load
      local.set 2
      i32.const 1196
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
      i32.const 1192
      local.get 2
      local.get 1
      i32.or
      i32.store
      i32.const 1196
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
  (func (;5;) (type 1) (param i32 i32 i32) (result i32)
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
          i32.const 160
          i32.add
          i32.store offset=4
          local.get 5
          local.get 3
          i32.const 168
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
          i32.const 1192
          i32.load
          local.set 3
          i32.const 1196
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
          i32.const 1192
          local.get 3
          local.get 4
          i32.or
          i32.store
          i32.const 1196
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
            i32.const 1196
            i32.load
            local.tee 2
            local.set 6
            i32.const 1192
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
                    call 13
                    local.tee 10
                    local.set 7
                    global.get 6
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
                      i32.const 168
                      i32.add
                      i32.load
                      local.tee 1
                      local.get 2
                      i32.const 160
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
                        i32.const 164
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
                      i32.const 1192
                      i32.load
                      local.set 2
                      i32.const 1196
                      i32.load
                      local.set 3
                      i32.const -2
                      i32.const -1
                      local.get 8
                      i32.const 0
                      call 16
                      local.set 1
                      global.get 6
                      local.set 4
                      i32.const 1192
                      local.get 2
                      local.get 1
                      i32.and
                      i32.store
                      i32.const 1196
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
                  i32.const 1196
                  i32.load
                  local.set 6
                  i32.const 1192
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
                  i32.const 168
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
                    i32.const 160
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
                  i32.const 160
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
  (func (;7;) (type 3) (result i32)
    global.get 0
    return)
  (func (;8;) (type 6) (param i32)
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
  (func (;12;) (type 2) (param i32 i32 i32 i32) (result i32)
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
  (func (;13;) (type 4) (param i32 i32) (result i32)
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
      global.set 6
      local.get 2
      return
    end
    i32.const 0
    global.set 6
    i32.const 64
    return)
  (func (;14;) (type 2) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call 12
    local.set 3
    local.get 3
    return)
  (func (;15;) (type 4) (param i32 i32) (result i32)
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
  (func (;16;) (type 2) (param i32 i32 i32 i32) (result i32)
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
    global.set 6
    local.get 0
    local.get 9
    i32.or
    return)
  (table (;0;) 2 2 funcref)
  (memory (;0;) 1 1)
  (global (;0;) (mut i32) (i32.const 9392))
  (global (;1;) i32 (i32.const 80))
  (global (;2;) i32 (i32.const 128))
  (global (;3;) i32 (i32.const 9392))
  (global (;4;) (mut i32) (i32.const 0))
  (global (;5;) (mut i32) (i32.const 0))
  (global (;6;) (mut i32) (i32.const 0))
  (export "memory" (memory 0))
  (export "entry" (func 0))
  (export "in" (global 1))
  (export "out" (global 2))
  (export "__indirect_function_table" (table 0))
  (export "__errno_location" (func 2))
  (export "htonl" (func 10))
  (export "htons" (func 11))
  (export "ntohs" (func 11))
  (export "malloc" (func 6))
  (export "__heap_base" (global 3))
  (export "stackSave" (func 7))
  (export "stackRestore" (func 8))
  (export "stackAlloc" (func 9))
  (elem (;0;) (i32.const 1) func 3)
  (data (;0;) (i32.const 64) "\01")
  (data (;1;) (i32.const 80) "q\15\94\d6\81\e8r\90\d9\09=\bc[\95\cd\14\b6\fc\0a\ed\199\da\81\b9\f5\f6\1e\a5~X\b0\b0$"))
