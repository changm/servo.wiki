# Implement specification-conforming image loads

**Background information**: The HTML5 specification defines a [surprisingly complex model](https://html.spec.whatwg.org/multipage/embedded-content.html#update-the-image-data) for loading images in a web page. Servo's current implementation is [straightforward, but non-compliant](http://mxr.mozilla.org/servo/source/components/script/dom/htmlimageelement.rs#107) in a number of important ways. The goal of this project is to implement image loading behaviour that is both more correct and easy to verify against the text of the specification.

Note, students from Trinity College Dublin worked on this and submitted [this pull request](https://github.com/servo/servo/pull/9021). The project still needs to be adapted to take this into account.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* define data types to represent the [image request](https://html.spec.whatwg.org/multipage/embedded-content.html#image-request) concept, and add pending and current requests to the `HTMLImageElement` type in `htmlimageelement.rs`
* implement the [crossOrigin attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#dom-img-crossorigin) using the `make_getter`/`make_setter` macros and uncommenting the attribute in `HTMLImageElement.webidl`
* implement the [currentSrc attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#dom-img-currentsrc) by adding the [appropriate attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#the-img-element:dom-img-currentsrc) to `HTMLImageElement.webidl`
* add a [command](http://mxr.mozilla.org/servo/source/components/net_traits/image_cache_task.rs#65) for the image cache task that accepts a URL and a vector of bytes. This command should [instruct the cache](http://mxr.mozilla.org/servo/source/components/net/image_cache_task.rs#194) to store this data as a newly-complete network request and continue decoding the result into pixel data.

**Subsequent steps**:
* replace the code in `htmlimageelement.rs` that instructs the image cache to fetch a URL with code that directly performs a network request (see `HTMLScriptElement::prepare` for an example that uses the `NetworkListener` helper and `Document::load_async`). The result should be sent to the image cache using the newly-added command.
* implement the [parse a srcset attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#parse-a-srcset-attribute) algorithm
* implement the [parse a sizes attribute](https://html.spec.whatwg.org/multipage/embedded-content.html#parse-a-sizes-attribute) algorithm
* implement the [normalize the source densities](https://html.spec.whatwg.org/multipage/embedded-content.html#normalise-the-source-densities) algorithm
* create stub implementations of the algorithms for [update the image data](https://html.spec.whatwg.org/multipage/embedded-content.html#update-the-image-data) and [environment changes](https://html.spec.whatwg.org/multipage/embedded-content.html#img-environment-changes). These will be methods named things like `update_the_image_data` that consist of calls to other stub methods like `await_a_stable_state()` as necessary, but where functionality already exists (eg. inspecting element attributes, parents, etc.) there can be real implementations of the relevant steps.
