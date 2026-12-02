#![allow(clippy::all)]
#![allow(unused)]
use std::{
    cell::{Ref, RefCell, RefMut},
    ops::{Deref, DerefMut},
    rc::Rc,
};

#[derive(Debug)]
struct A {
    data: u32,
}

#[derive(Debug)]
struct B {
    data: u32,
}

#[derive(Debug)]
struct User1<'a> {
    a: &'a RefCell<A>,
    b: &'a RefCell<B>,
}

#[derive(Debug)]
struct User2<'a> {
    a: &'a RefCell<A>,
    b: Rc<RefCell<B>>,
}

#[test]
fn test_shared_obj() {
    let a = RefCell::new(A { data: 1 });
    let b = Rc::new(RefCell::new(B { data: 1 }));

    let au1 = User1 { a: &a, b: &b };
    let au2 = User2 {
        a: &a,
        b: b.clone(),
    };

    {
        let mut a = au1.a.borrow_mut();
        a.data += 4;
        a.data += 4;
    }
    {
        au2.a.borrow_mut().data += 4;
    }

    println!("{:?}", au1.a.borrow().data);
}
