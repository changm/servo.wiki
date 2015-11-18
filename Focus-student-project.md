# Improve document focus support

**Background information**: [Keyboard focus](https://html.spec.whatwg.org/multipage/interaction.html#focus) is an important concept for many web applications. Servo currently supports only the bare minimum required to implement text input in form controls on web pages; this project will greatly improve the usability of sites containing forms for users who use the keyboard in order to quickly navigate through pages.

**Initial step**: build Servo, then mail the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group.

**Subsequent steps**:
* Create a sequential focus ordering list vector that is stored in the Document object. When new elements are added to the document (see `bind_to_tree` in element.rs), they should be added to this list in [tree order](https://html.spec.whatwg.org/multipage/infrastructure.html#tree-order) if their `SEQUENTIALLY_FOCUSABLE` flag is set.  (See [#5858] for details on this flag, which is also called the "tabindex focus flag.")
* Add a `handle_event` implementation (of the `VirtualMethods` trait) for the `Document` object that processes `tab` and `shift + tab` key events. This should cause the document focus to transition to the next (or previous) element present in the sequential list, and wrap around when the list is exhausted.
* Process the `autofocus` attribute on HTMLInputElement according to [the spec](https://html.spec.whatwg.org/#autofocusing-a-form-control:-the-autofocus-attribute).

TODO: implement click-based positioning too?

[#5858]: https://github.com/servo/servo/pull/5858