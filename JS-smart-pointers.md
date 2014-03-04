### What is this `JS<T>` type?

DOM objects have special lifetime requirements due to their interactions with the JavaScript engine, which requires us to use smart pointers to encapsulate them. That may sound complicated, but it's actually very easy in practice. `JS<T>` types should be passed by reference when possible, and cloned when necessary (this only clones the pointer container, not the underlying DOM object).

### If I have a `JS<Node>`, how do I call a method/access a property on `Node`?

```rust
fn do_something(node: &JS<Node>) {
  node.get().parent_node().map(|parent| ...);
}

fn do_some_mutation(node: &mut JS<Node>) {
  node.get_mut().something = Some(5);
}
```

The `get` and `get_mut` methods will return a borrowed reference to the wrapped DOM object, allowing you to interact with it as you would expect.

### How can I perform casts up and down a DOM hierarchy?

Let's say you have a `JS<Element>` type. `Node` is a parent type of `Element`, and `HTMLTitleElement` is a derived class of Element. Therefore, we can do the following:

```rust
let base: JS<Node> = NodeCast::from(element);
if base.get().type_id() == ElementNodeTypeId(HTMLTitleElementTypeId) {
  let derived: JS<HTMLTitleElement> = HTMLTitleElementCast::to(element);
}
```

Downcasting is an unsafe operation, so you must be confident that the cast will succeed or task failure will occur.