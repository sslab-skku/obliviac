#![cfg(test)]
#![allow(soft_unstable)]

use crate::omachine::emulator::Emulator;
use crate::omachine::machine::test_runner::TestInputBuilder;
use crate::omachine::machine::MachineConfig;
use crate::{oarch::codec::Program, omachine::machine::MachineCompiler};
use anyhow::Result;

#[test]
fn test_call_ret() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"
    !CODE:
    @add:
        add $-2 $-1
        local_set $-2
        ret

    @entry:
        const 0x100
        const 1
        call @add
        seek_sp -1
        .exit:
        exit
    "#,
    )?;

    TestInputBuilder::default()
        .prg(prg.clone())
        .machine_config(MachineConfig {
            m_ip: prg.sym("@entry")? as u32,
            ..Default::default()
        })
        .expected_sp(1)
        .expected_bp(0)
        .expected_fp(0)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .expected_top_value(0x101)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}

#[test]
fn t_recursive() -> Result<()> {
    let prg = Program::from_asm_str(
        r#"!CODE:
            @sum: ; sum(n) = n + sum(n-1)
                local_get -1 ; arg0
                const 0
                eq
                jif 'base
                    local_get -1 ; arg0
                    const 1
                    sub
                    call @sum
                    local_get -1 ; arg0
                    add
                    local_set -1
                    ret
                'base:
                ret 0
            @entry:
                const 10000
                call @sum
                ; seek_sp -1
                .exit:
                exit
            "#,
    )?;

    let mc = MachineCompiler {
        ..MachineCompiler::default_test(100000000)
    };

    TestInputBuilder::default()
        .prg(prg.clone())
        .machine_compiler(mc)
        .machine_config(MachineConfig {
            max_stack_size: 8 * 64 * 4 * 4 * 10,
            max_frame_size: 8 * 64 * 4 * 4 * 10,
            m_ip: prg.sym("@entry")? as u32,
            fo_code: (2, 10),
            fo_data: (8, 20),
            fo_stack: (2, 10),
            fo_frame: (2, 10),
            ..MachineConfig::default()
        })
        // .expected_sp(1)
        // .expected_bp(0)
        // .expected_fp(0)
        .expected_ip(prg.sym("@entry.exit")? as u32)
        .expected_top_value(50005000)
        .build()?
        .run_test_without_oram()?;

    Ok(())
}
