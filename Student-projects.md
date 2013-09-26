These projects are high-impact, and could take longer than 24-45 hours of work. They are often comprised of many smaller parts, so simply completing a subset of prioritized work would also be totally acceptable. This is a live document, so check back often.

* The 2D canvas API ([Canvas spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/the-canvas-element.html#the-canvas-element), [2D spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/the-canvas-element.html#2dcontext)) - this should largely be a matter of delegating to the Azure APIs that support these operations already.
* The WebGL canvas API ([Canvas spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/the-canvas-element.html#the-canvas-element), [WebGL spec](https://www.khronos.org/registry/webgl/specs/1.0/))
* Implement XMLHttpRequest ([reference](https://developer.mozilla.org/en-US/docs/Web/API/XMLHttpRequest), [spec](http://xhr.spec.whatwg.org/)) - can focus on basic, same-origin synchronous XHR, expand to cross-origin if time permits
* Implement CSS transforms ([spec](http://www.w3.org/TR/css3-transforms/))
* Table layout ([spec](http://www.w3.org/TR/CSS2/tables.html)) - hard to do perfectly; getting a [first approximation](http://dbaron.org/css/intrinsic/) would be super. See [Firefox's code](http://mxr.mozilla.org/mozilla-central/source/layout/tables/BasicTableLayoutStrategy.cpp) for reference, too.
* Implement Element.innerHTML and Element.outerHTML getters ([spec](http://domparsing.spec.whatwg.org/#innerhtml), [reference](https://developer.mozilla.org/en-US/docs/Web/API/Element.innerHTML))
* Implement Window.sessionStorage (and shim Window.localStorage too) ([spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/webstorage.html#webstorage))
* Dynamic style additions/removals ([issue #976](https://github.com/mozilla/servo/issues/976))
* Cookie support for network requests, and Document.cookie ([spec](http://www.w3.org/Protocols/rfc2109/rfc2109))
* Investigate Webkit embedding API - we want Servo to be embeddable with as few changes as possible. Research the API, report on what we need to change/make available, perform prototyping.