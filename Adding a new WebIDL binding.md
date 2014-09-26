* Add the new webidl file to [components/script/dom/webidls](https://github.com/servo/servo/blob/master/components/script/dom/webidls)
* Create your implementation `lowercasename.rs` in [components/script/dom](https://github.com/servo/servo/blob/master/components/script/dom) - you'll need a `#[deriving(Encodable)]` struct containing a Reflector at minimum, as well as implementation of the `Reflectable` trait. Look at [blob.rs](https://github.com/servo/servo/blob/master/components/script/dom/blob.rs) for a nice, minimal reference.
* Add your implementation to script crate [lib.rs](https://github.com/servo/servo/blob/master/src/components/script/lib.rs) to ensure it is compiled.
* Build, and fix up any compile errors (such as missing methods or incorrect argument types in your new implementation).

There's an example of a [simple HTML element addition](https://github.com/servo/servo/commit/22e02b573d546f9e0eea3318e2691d3144735fc5) which deviates a bit from the above steps.