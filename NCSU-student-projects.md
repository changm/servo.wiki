All of these projects will require reading and writing [Rust](http://rust-lang.org/) code; see the language [tutorial](http://doc.rust-lang.org/tutorial.html) for an introduction.

* Implement Window.sessionStorage (and shim Window.localStorage too) ([spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/webstorage.html#webstorage))
* Implement the WebSocket API and demonstrate a page communicating with a WebSocket server - [HTML spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/comms.html#network), [protocol](http://tools.ietf.org/html/rfc6455)
* Integrate an XML parser (such as [RustyXML](https://github.com/Florob/RustyXML) or [rust-xml](https://github.com/netvl/rust-xml)) into Servo to allow viewing XHTML files (such as the ones in the web-platform-tests test collection) - [XML parsing spec](http://www.whatwg.org/specs/web-apps/current-work/multipage/xhtml.html#parsing-xhtml-documents)
* Expand the coverage of the [developer tools](https://github.com/servo/servo/pull/3172) for inspecting web content in Servo remotely from a Firefox browser - requires the ability to read [JavaScript code in Firefox](http://mxr.mozilla.org/mozilla-central/source/toolkit/devtools/server/actors/)
* Implement proper [JS error reporting](https://github.com/servo/servo/issues/3311)
* Implement the Element [innerHTML setter](https://github.com/servo/servo/issues/849) - [spec](http://domparsing.spec.whatwg.org/#innerhtml)
* Implement [MIME sniffing](https://github.com/servo/servo/issues/3144) - [spec](http://mimesniff.spec.whatwg.org/)