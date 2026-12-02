(module
  (type $t0 (func (result i32)))
  (type $t1 (func (param i32) (result i32)))
  (type $t2 (func))
  (type $t3 (func (param i32 i32 i32 i32 i32) (result i32)))
  (type $t4 (func (param i32 i32 i32 i32 i32 i32) (result i32)))
  (type $t5 (func (param i32)))
  (type $t6 (func (param i32 i32) (result i32)))
  (func $f0 (type $t2)
    call $emscripten_stack_init)
  (func $eval_base64 (type $t4) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (result i32)
    (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 i32) (local $l24 i32) (local $l25 i32) (local $l26 i32) (local $l27 i32) (local $l28 i32) (local $l29 i32) (local $l30 i32) (local $l31 i32) (local $l32 i32) (local $l33 i32) (local $l34 i32) (local $l35 i32)
    global.get $g0
    local.set $l6
    i32.const 48
    local.set $l7
    local.get $l6
    local.get $l7
    i32.sub
    local.set $l8
    local.get $l8
    global.set $g0
    local.get $l8
    local.get $p0
    i32.store offset=44
    local.get $l8
    local.get $p1
    i32.store offset=40
    local.get $l8
    local.get $p2
    i32.store offset=36
    local.get $l8
    local.get $p3
    i32.store offset=32
    local.get $l8
    local.get $p4
    i32.store offset=28
    local.get $l8
    local.get $p5
    i32.store offset=24
    i32.const 0
    local.set $l9
    local.get $l8
    local.get $l9
    i32.store offset=20
    block $B0
      loop $L1
        local.get $l8
        i32.load offset=44
        local.set $l10
        i32.const -1
        local.set $l11
        local.get $l10
        local.get $l11
        i32.add
        local.set $l12
        local.get $l8
        local.get $l12
        i32.store offset=44
        i32.const 0
        local.set $l13
        local.get $l10
        local.get $l13
        i32.gt_u
        local.set $l14
        i32.const 1
        local.set $l15
        local.get $l14
        local.get $l15
        i32.and
        local.set $l16
        local.get $l16
        i32.eqz
        br_if $B0
        local.get $l8
        i32.load offset=28
        local.set $l17
        local.get $l8
        i32.load offset=36
        local.set $l18
        local.get $l8
        i32.load offset=32
        local.set $l19
        local.get $l8
        i32.load offset=40
        local.set $l20
        i32.const 16
        local.set $l21
        local.get $l8
        local.get $l21
        i32.add
        local.set $l22
        local.get $l22
        local.set $l23
        local.get $l17
        local.get $l18
        local.get $l23
        local.get $l19
        local.get $l20
        call $f2
        local.set $l24
        local.get $l8
        local.get $l24
        i32.store offset=20
        local.get $l8
        i32.load offset=24
        local.set $l25
        local.get $l8
        i32.load offset=36
        local.set $l26
        local.get $l8
        i32.load offset=28
        local.set $l27
        local.get $l8
        i32.load offset=16
        local.set $l28
        i32.const 12
        local.set $l29
        local.get $l8
        local.get $l29
        i32.add
        local.set $l30
        local.get $l30
        local.set $l31
        local.get $l25
        local.get $l26
        local.get $l31
        local.get $l27
        local.get $l28
        call $f3
        local.set $l32
        local.get $l8
        local.get $l32
        i32.store offset=20
        br $L1
      end
      unreachable
    end
    local.get $l8
    i32.load offset=20
    local.set $l33
    i32.const 48
    local.set $l34
    local.get $l8
    local.get $l34
    i32.add
    local.set $l35
    local.get $l35
    global.set $g0
    local.get $l33
    return)
  (func $f2 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32)
    block $B0
      local.get $p4
      br_if $B0
      local.get $p2
      i32.const 0
      i32.store
      i32.const 0
      return
    end
    block $B1
      local.get $p4
      i32.const 3
      i32.div_u
      local.tee $l5
      local.get $p4
      local.get $l5
      i32.const 3
      i32.mul
      i32.sub
      i32.const 0
      i32.ne
      i32.add
      local.tee $l6
      i32.const 1073741824
      i32.lt_u
      br_if $B1
      local.get $p2
      i32.const -1
      i32.store
      i32.const -42
      return
    end
    local.get $l6
    i32.const 2
    i32.shl
    local.set $l6
    block $B2
      block $B3
        local.get $p0
        i32.eqz
        br_if $B3
        local.get $p1
        local.get $l6
        i32.gt_u
        br_if $B2
      end
      local.get $p2
      local.get $l6
      i32.const 1
      i32.or
      i32.store
      i32.const -42
      return
    end
    i32.const 0
    local.set $l7
    block $B4
      block $B5
        local.get $p4
        i32.const 3
        i32.ge_u
        br_if $B5
        local.get $p0
        local.set $l5
        br $B4
      end
      local.get $l5
      i32.const 3
      i32.mul
      local.set $l8
      local.get $p0
      local.set $l5
      loop $L6
        local.get $p3
        i32.load8_u offset=2
        local.set $p1
        local.get $p3
        i32.load8_u offset=1
        local.set $l6
        local.get $l5
        local.get $p3
        i32.load8_u
        local.tee $l9
        i32.const 2
        i32.shr_u
        call $f4
        i32.store8
        local.get $l5
        local.get $l6
        i32.const 4
        i32.shr_u
        local.get $l9
        i32.const 4
        i32.shl
        i32.const 48
        i32.and
        i32.or
        call $f4
        i32.store8 offset=1
        local.get $l5
        local.get $p1
        i32.const 6
        i32.shr_u
        local.get $l6
        i32.const 2
        i32.shl
        i32.const 60
        i32.and
        i32.or
        call $f4
        i32.store8 offset=2
        local.get $l5
        local.get $p1
        i32.const 63
        i32.and
        call $f4
        i32.store8 offset=3
        local.get $l5
        i32.const 4
        i32.add
        local.set $l5
        local.get $p3
        i32.const 3
        i32.add
        local.set $p3
        local.get $l7
        i32.const 3
        i32.add
        local.tee $l7
        local.get $l8
        i32.lt_u
        br_if $L6
      end
    end
    block $B7
      local.get $l7
      local.get $p4
      i32.ge_u
      br_if $B7
      local.get $p3
      i32.load8_u
      local.set $p1
      i32.const 0
      local.set $l6
      block $B8
        local.get $l7
        i32.const 1
        i32.add
        local.get $p4
        i32.ge_u
        local.tee $l7
        br_if $B8
        local.get $p3
        i32.load8_u offset=1
        local.set $l6
      end
      local.get $l5
      local.get $p1
      i32.const 252
      i32.and
      i32.const 2
      i32.shr_u
      call $f4
      i32.store8
      local.get $l5
      local.get $p1
      i32.const 4
      i32.shl
      i32.const 48
      i32.and
      local.get $l6
      i32.const 4
      i32.shr_u
      i32.or
      call $f4
      i32.store8 offset=1
      i32.const 61
      local.set $p3
      block $B9
        local.get $l7
        br_if $B9
        local.get $l6
        i32.const 2
        i32.shl
        i32.const 60
        i32.and
        call $f4
        local.set $p3
      end
      local.get $l5
      i32.const 61
      i32.store8 offset=3
      local.get $l5
      local.get $p3
      i32.store8 offset=2
      local.get $l5
      i32.const 4
      i32.add
      local.set $l5
    end
    local.get $p2
    local.get $l5
    local.get $p0
    i32.sub
    i32.store
    local.get $l5
    i32.const 0
    i32.store8
    i32.const 0)
  (func $f3 (type $t3) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (result i32)
    (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32)
    i32.const 0
    local.set $l5
    block $B0
      block $B1
        block $B2
          local.get $p4
          i32.eqz
          br_if $B2
          i32.const 0
          local.set $l6
          i32.const 0
          local.set $l7
          loop $L3
            block $B4
              local.get $p3
              local.get $l7
              i32.add
              i32.load8_u
              local.tee $l8
              i32.const 32
              i32.ne
              br_if $B4
              local.get $l7
              i32.const 1
              i32.add
              local.tee $l7
              local.get $p4
              i32.ge_u
              br_if $B4
              local.get $p4
              local.get $l7
              local.get $p4
              local.get $l7
              i32.gt_u
              select
              local.set $l9
              loop $L5
                local.get $p3
                local.get $l7
                i32.add
                i32.load8_u
                i32.const 32
                i32.ne
                br_if $B4
                local.get $l7
                i32.const 1
                i32.add
                local.tee $l7
                local.get $l9
                i32.ne
                br_if $L5
              end
              local.get $l9
              local.set $l7
            end
            block $B6
              block $B7
                local.get $p4
                local.get $l7
                i32.ne
                br_if $B7
                local.get $p4
                local.set $l7
                br $B6
              end
              local.get $p3
              local.get $l7
              i32.add
              local.tee $l10
              i32.load8_s
              local.set $l9
              block $B8
                block $B9
                  block $B10
                    block $B11
                      local.get $p4
                      local.get $l7
                      i32.sub
                      i32.const 2
                      i32.lt_u
                      br_if $B11
                      local.get $l9
                      i32.const 13
                      i32.ne
                      br_if $B11
                      local.get $l10
                      i32.const 1
                      i32.add
                      i32.load8_u
                      i32.const 10
                      i32.eq
                      br_if $B8
                      i32.const 13
                      local.set $l9
                      local.get $l8
                      i32.const 32
                      i32.ne
                      br_if $B10
                      i32.const -44
                      return
                    end
                    local.get $l9
                    i32.const 10
                    i32.eq
                    br_if $B8
                    i32.const -44
                    local.set $l10
                    local.get $l8
                    i32.const 32
                    i32.eq
                    br_if $B0
                    local.get $l9
                    i32.const 0
                    i32.lt_s
                    br_if $B0
                    local.get $l9
                    i32.const 61
                    i32.ne
                    br_if $B10
                    local.get $l5
                    i32.const 1
                    i32.gt_u
                    br_if $B0
                    local.get $l5
                    i32.const 1
                    i32.add
                    local.set $l5
                    br $B9
                  end
                  i32.const -44
                  local.set $l10
                  local.get $l5
                  br_if $B0
                  i32.const 0
                  local.set $l5
                  local.get $l9
                  i32.const 255
                  i32.and
                  call $f5
                  i32.const 0
                  i32.lt_s
                  br_if $B0
                end
                local.get $l6
                i32.const 1
                i32.add
                local.set $l6
              end
              local.get $l7
              i32.const 1
              i32.add
              local.tee $l7
              local.get $p4
              i32.lt_u
              br_if $L3
            end
          end
          block $B12
            local.get $l6
            br_if $B12
            i32.const 0
            local.set $l5
            br $B2
          end
          local.get $l6
          i32.const 3
          i32.shr_u
          i32.const 6
          i32.mul
          local.get $l5
          i32.sub
          local.get $l6
          i32.const 7
          i32.and
          i32.const 6
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
          i32.add
          local.set $l5
          i32.const -42
          local.set $l10
          local.get $p0
          i32.eqz
          br_if $B1
          local.get $p1
          local.get $l5
          i32.lt_u
          br_if $B1
          local.get $p0
          local.set $l6
          block $B13
            local.get $l7
            i32.eqz
            br_if $B13
            i32.const 0
            local.set $l10
            local.get $p0
            local.set $l6
            i32.const 0
            local.set $l5
            i32.const 0
            local.set $l8
            loop $L14
              block $B15
                block $B16
                  local.get $p3
                  i32.load8_u
                  local.tee $p4
                  i32.const -10
                  i32.add
                  local.tee $l9
                  i32.const 22
                  i32.gt_u
                  br_if $B16
                  i32.const 1
                  local.get $l9
                  i32.shl
                  i32.const 4194313
                  i32.and
                  br_if $B15
                end
                local.get $l8
                i32.const 6
                i32.shl
                local.set $l8
                block $B17
                  block $B18
                    local.get $p4
                    i32.const 61
                    i32.ne
                    br_if $B18
                    local.get $l10
                    i32.const 1
                    i32.add
                    local.set $l10
                    br $B17
                  end
                  local.get $l8
                  local.get $p4
                  call $f5
                  i32.or
                  local.set $l8
                end
                local.get $l5
                i32.const 1
                i32.add
                local.tee $l5
                i32.const 4
                i32.ne
                br_if $B15
                local.get $l6
                local.get $l8
                i32.const 16
                i32.shr_u
                i32.store8
                i32.const 0
                local.set $l5
                block $B19
                  local.get $l10
                  i32.const 1
                  i32.le_u
                  br_if $B19
                  local.get $l6
                  i32.const 1
                  i32.add
                  local.set $l6
                  br $B15
                end
                local.get $l6
                local.get $l8
                i32.const 8
                i32.shr_u
                i32.store8 offset=1
                block $B20
                  local.get $l10
                  i32.eqz
                  br_if $B20
                  local.get $l6
                  i32.const 2
                  i32.add
                  local.set $l6
                  i32.const 1
                  local.set $l10
                  br $B15
                end
                local.get $l6
                local.get $l8
                i32.store8 offset=2
                local.get $l6
                i32.const 3
                i32.add
                local.set $l6
                i32.const 0
                local.set $l5
                i32.const 0
                local.set $l10
              end
              local.get $p3
              i32.const 1
              i32.add
              local.set $p3
              local.get $l7
              i32.const -1
              i32.add
              local.tee $l7
              br_if $L14
            end
          end
          local.get $l6
          local.get $p0
          i32.sub
          local.set $l5
        end
        i32.const 0
        local.set $l10
      end
      local.get $p2
      local.get $l5
      i32.store
    end
    local.get $l10)
  (func $f4 (type $t1) (param $p0 i32) (result i32)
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
    local.get $p0
    i32.const -4
    i32.add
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
    i32.or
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
    i32.or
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
    i32.or
    i32.const 255
    i32.and)
  (func $f5 (type $t1) (param $p0 i32) (result i32)
    local.get $p0
    i32.const -70
    i32.add
    local.get $p0
    i32.const 65439
    i32.add
    i32.const 122
    local.get $p0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    local.get $p0
    i32.const -64
    i32.add
    local.get $p0
    i32.const 65471
    i32.add
    i32.const 90
    local.get $p0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    i32.or
    local.get $p0
    i32.const 5
    i32.add
    local.get $p0
    i32.const 65488
    i32.add
    i32.const 57
    local.get $p0
    i32.sub
    i32.or
    i32.const 8
    i32.shr_u
    i32.const -1
    i32.xor
    i32.and
    i32.or
    local.get $p0
    i32.const 20
    i32.add
    local.get $p0
    i32.const 65493
    i32.add
    i32.const 43
    local.get $p0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.and
    i32.or
    local.get $p0
    i32.const 17
    i32.add
    local.get $p0
    i32.const 65489
    i32.add
    i32.const 47
    local.get $p0
    i32.sub
    i32.or
    i32.const -1
    i32.xor
    i32.const 8
    i32.shr_u
    i32.and
    i32.or
    i32.const -1
    i32.add
    i32.extend8_s)
  (func $emscripten_stack_init (type $t2)
    i32.const 65536
    global.set $g2
    i32.const 0
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    global.set $g1)
  (func $emscripten_stack_get_free (type $t0) (result i32)
    global.get $g0
    global.get $g1
    i32.sub)
  (func $emscripten_stack_get_base (type $t0) (result i32)
    global.get $g2)
  (func $emscripten_stack_get_end (type $t0) (result i32)
    global.get $g1)
  (func $_emscripten_stack_restore (type $t5) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t0) (result i32)
    global.get $g0)
  (func $f12 (type $t6) (param $p0 i32) (param $p1 i32) (result i32)
    i32.const 0
    local.get $p0
    local.get $p0
    i32.const 153
    i32.gt_u
    select
    i32.const 1
    i32.shl
    i32.const 67456
    i32.add
    i32.load16_u
    i32.const 65536
    i32.add)
  (func $strerror (type $t1) (param $p0 i32) (result i32)
    local.get $p0
    local.get $p0
    call $f12)
  (table $__indirect_function_table 1 1 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 65536))
  (global $g1 (mut i32) (i32.const 0))
  (global $g2 (mut i32) (i32.const 0))
  (global $__heap_base i32 (i32.const 67776))
  (export "memory" (memory 0))
  (export "eval_base64" (func $eval_base64))
  (export "__indirect_function_table" (table 0))
  (export "strerror" (func $strerror))
  (export "__heap_base" (global 3))
  (export "emscripten_stack_init" (func $emscripten_stack_init))
  (export "emscripten_stack_get_free" (func $emscripten_stack_get_free))
  (export "emscripten_stack_get_base" (func $emscripten_stack_get_base))
  (export "emscripten_stack_get_end" (func $emscripten_stack_get_end))
  (export "_emscripten_stack_restore" (func $_emscripten_stack_restore))
  (export "emscripten_stack_get_current" (func $emscripten_stack_get_current))
  (data $d0 (i32.const 65536) "No error information\00Illegal byte sequence\00Domain error\00Result not representable\00Not a tty\00Permission denied\00Operation not permitted\00No such file or directory\00No such process\00File exists\00Value too large for data type\00No space left on device\00Out of memory\00Resource busy\00Interrupted system call\00Resource temporarily unavailable\00Invalid seek\00Cross-device link\00Read-only file system\00Directory not empty\00Connection reset by peer\00Operation timed out\00Connection refused\00Host is down\00Host is unreachable\00Address in use\00Broken pipe\00I/O error\00No such device or address\00Block device required\00No such device\00Not a directory\00Is a directory\00Text file busy\00Exec format error\00Invalid argument\00Argument list too long\00Symbolic link loop\00Filename too long\00Too many open files in system\00No file descriptors available\00Bad file descriptor\00No child process\00Bad address\00File too large\00Too many links\00No locks available\00Resource deadlock would occur\00State not recoverable\00Previous owner died\00Operation canceled\00Function not implemented\00No message of desired type\00Identifier removed\00Device not a stream\00No data available\00Device timeout\00Out of streams resources\00Link has been severed\00Protocol error\00Bad message\00File descriptor in bad state\00Not a socket\00Destination address required\00Message too large\00Protocol wrong type for socket\00Protocol not available\00Protocol not supported\00Socket type not supported\00Not supported\00Protocol family not supported\00Address family not supported by protocol\00Address not available\00Network is down\00Network unreachable\00Connection reset by network\00Connection aborted\00No buffer space available\00Socket is connected\00Socket not connected\00Cannot send after socket shutdown\00Operation already in progress\00Operation in progress\00Stale file handle\00Remote I/O error\00Quota exceeded\00No medium found\00Wrong medium type\00Multihop attempted\00Required key not available\00Key has expired\00Key has been revoked\00Key was rejected by service\00\00\00\00\00\00\00\00\00\a5\02[\00\f0\01\b5\05\8c\05%\01\83\06\1d\03\94\04\ff\00\c7\031\03\0b\06\bc\01\8f\01\7f\03\ca\04+\00\da\06\af\00B\03N\03\dc\01\0e\04\15\00\a1\06\0d\01\94\02\0b\028\06d\02\bc\02\ff\02]\03\e7\04\0b\07\cf\02\cb\05\ef\05\db\05\e1\02\1e\06E\02\85\00\82\02l\03o\04\f1\00\f3\03\18\05\d9\00\da\03L\06T\02{\01\9d\03\bd\04\00\00Q\00\15\02\bb\00\b3\03m\00\ff\01\85\04/\05\f9\048\00e\01F\01\9f\00\b7\06\a8\01s\02S\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00!\04\00\00\00\00\00\00\00\00/\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\005\04G\04V\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\a0\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00F\05`\05n\05a\06\00\00\cf\01\00\00\00\00\00\00\00\00\c9\06\e9\06\f9\06\1e\079\07I\07^\07"))
