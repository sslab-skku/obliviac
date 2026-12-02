use std::{marker::PhantomData, ops::Deref};

struct Foo {
    a: u32,
    b: u32,
}

// A wrapper type that acts like it contains data of type T
struct FooRef<'a> {
    value: &'a Foo,
    // PhantomData to indicate we logically use T
    _marker: PhantomData<&'a Foo>,
}

impl<'a> AsRef<Foo> for FooRef<'a> {
    fn as_ref(&self) -> &Foo {
        self.value
    }
}

impl<'a> FooRef<'a> {
    fn new(value: &'a Foo) -> Self {
        FooRef {
            value,
            _marker: PhantomData,
        }
    }
}

impl<'a> Deref for FooRef<'a> {
    type Target = Foo;

    fn deref(&self) -> &Self::Target {
        self.value
    }
}

// impl<T> Wrapper<T> {
//     fn new(value: u32) -> Self {
//         Wrapper {
//             value,
//             _marker: PhantomData,
//         }
//     }

//     fn get_value(&self) -> u32 {
//         self.value
//     }
// }

fn main() {
    // Create wrappers with different phantom types
    let foo = Foo { a: 1, b: 2 };
    let foo_ref = FooRef::new(&foo);
    // foo_ref.as_ref().a

    // wrapper_i32.
}
