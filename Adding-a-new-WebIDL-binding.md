* Add the new webidl file to [src/components/script/dom/webidls](https://github.com/mozilla/servo/blob/master/src/components/script/dom/webidls)
* Add an entry to [Bindings.conf](https://github.com/mozilla/servo/blob/master/src/components/script/dom/bindings/codegen/Bindings.conf)
* Create your implementation `lowercasename.rs` in [src/components/script/dom](https://github.com/mozilla/servo/blob/master/src/components/script/dom) - you'll need a `#[deriving(Encodable)]` struct containing a Reflector at minimum, as well as implementation of the `Reflectable` trait. Look at [blob.rs](https://github.com/mozilla/servo/blob/master/src/components/script/dom/blob.rs) for a nice, minimal reference.
* Add your implementation to [script.rs](https://github.com/mozilla/servo/blob/master/src/components/script/script.rs) to ensure it is compiled.
* Build, and fix up any compile errors (such as missing methods or incorrect argument types in your new implementation).

There's an example of a [simple HTML element addition](https://github.com/mozilla/servo/commit/22e02b573d546f9e0eea3318e2691d3144735fc5) which deviates a bit from the above steps.