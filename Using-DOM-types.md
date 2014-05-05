### What are these `JS<T>`, `JSRef<T>`, and `Temporary<T>` types?

DOM objects have special lifetime requirements due to their interactions with the JavaScript engine, which requires us to use smart pointers to encapsulate them. That may sound complicated, but it's actually straightforward in practice:

* all DOM types must contain `JS<T>` for fields that are DOM types (eg. `parent_node: Option<JS<Node>>`)
* all WebIDL methods for a DOM type Foo must be declared in a public `FooMethods` trait and implemented on the `JSRef<'a, Foo>` smart pointer
* all non-WebIDL methods for a DOM type Foo must be declared in other traits (eg. `FooHelpers` and `PrivateFooHelpers` to separate public and private methods) and implemented on the `JSRef<'a, Foo>` smart pointer
* all DOM type arguments to any function must be `&JSRef<T>` or `&mut JSRef<T>`
* all functions that return DOM type values must return `Temporary<T>`

### How do I obtain a `JSRef<T>` value?

`JSRef<T>` values are safe references to rooted DOM values. In practice this means you must root a DOM value (either `Temporary<T>` or `JS<T>`) via the `root` method, then dereference the root to obtain a `JSRef<T>`, like so:

```rust
let window = self.window.root();
takes_a_window(&*window);
let mut document = window.Document().root();
modifies_a_document(&mut *document);
```

### If I have a `JSRef<Node>`, how do I access a property on `Node`?

`JSRef<T>` values are safe references to DOM values, and will automatically dereference to the underlying Rust value.

```rust
fn do_something(node: &JSRef<Node>) {
  node.parent_node.root().map(|parent| ...);
}

fn do_some_mutation(node: &mut JSRef<Node>) {
  node.something = Some(5);
}
```

### If I have a `JS<T>`, how can I call methods on it?

`JS<T>` values represent JS-owned values that the SpiderMonkey garbage collector can automatically trace. This means they're safe in general (ie. the member will not be garbage collected while the enclosing object is reachable), but in order to guarantee correctness, `JS<T>` members must be rooted in order to be used. This is straightforward:

```rust
//self.window.SetTimeout(...); //error - no SetTimeout method for JS<Window>
let window = self.window.root(); //returns a Root<Window> - rarely required to explicitly type
window.SetTimeout(....); // success - SetTimeout is implemented for JSRef<Window>, reachable implicitly via Root<Window>
```

### If I have a `Temporary<T>`, how can I interact with it?

`Temporary<T>` represents return values from functions. The underlying object may or may not be otherwise rooted, so Temporary values remain rooted for the duration of their lifetime. To call methods on it, a `Tempoary<T>` value must be explicitly rooted like a `JS<T>`, via the `root` method:

```rust
let foo = foo_list.first().root();
foo.DoSomething();
```

To store a `Temporary<T>` value in another DOM type, you will need to use the `assign` method of the `OptionalSettable` trait, since `JS<T>` and `Temporary<T>` are not interchangeable:

```rust
self.window.assign(iframe.GetContentWindow());
```

### How can I perform casts up and down a DOM hierarchy?

Let's say you have a `&JSRef<Element>` type. `Node` is a parent type of `Element`, and `HTMLTitleElement` is a derived class of Element. Therefore, we can do the following:

```rust
let base: &JSRef<Node> = NodeCast::from_ref(element);
let derived: Option<&JSRef<HTMLTitleElement>> = HTMLTitleElementCast::to_ref(element);
```

Downcasting is a fallible operation, so you need to unwrap the resulting value (and risk failure) or pattern match against `Some`. There are also `from_mut_ref` and `to_mut_ref` methods, along with `from_unrooted` (which takes a Temporary argument for historical reasons).