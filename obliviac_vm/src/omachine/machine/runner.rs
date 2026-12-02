use std::rc::Rc;

use crate::oarch::Program;

pub struct RunSpec {
    pub prg: Rc<Program>,
    pub entry: String,
    pub args: Vec<u32>,
    pub repeat: u32,

    pub fo_period_data: u32,
    pub fo_period_code: u32,
    pub fo_period_stack: u32,
    pub fo_period_frame: u32,
}

impl RunSpec {}
