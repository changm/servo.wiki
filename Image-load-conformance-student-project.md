# Implement specification-conforming image loads

**Background information**: The HTML5 specification defines a [surprisingly complex model](https://html.spec.whatwg.org/multipage/embedded-content.html#update-the-image-data) for loading images in a web page. Servo's current implementation is [straightforward, but non-compliant](http://mxr.mozilla.org/servo/source/components/script/dom/htmlimageelement.rs#107) in a number of important ways. The goal of this project is to implement image loading behaviour that is both more correct and easy to verify against the text of the specification.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* define data types to represent the [image request](https://html.spec.whatwg.org/multipage/embedded-content.html#image-request) concept, and add pending and current requests to the `HTMLImageElement` type in `htmlimageelement.rs`
* create stub implementations of the algorithms for `[update the image data](https://html.spec.whatwg.org/multipage/embedded-content.html#update-the-image-data)` and `[environment changes](https://html.spec.whatwg.org/multipage/embedded-content.html#img-environment-changes)`. These will be methods named things like `update_the_image_data` that consist of calls to other stub methods like `await_a_stable_state()` as necessary, but where functionality already exists (eg. inspecting element attributes, parents, etc.) there can be real implementations of the relevant steps.
* implement the [crossOrigin attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#dom-img-crossorigin) using the `make_getter`/`make_setter` macros and uncommenting the attribute in `HTMLImageElement.webidl`
* implement the [currentSrc attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#dom-img-currentsrc) by adding the [appropriate attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#the-img-element:dom-img-currentsrc) to `HTMLImageElement.webidl`

**Subsequent steps**:
* 