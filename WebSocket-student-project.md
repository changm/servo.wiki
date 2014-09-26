# Implement WebSockets

**Background information**: The WebSocket technology in web browsers is relatively new, and addresses the lack of arbitrary TCP/UDP connections from JS in web pages. The protocol to connect to a server is well-specified, as is the protocol to sending and receiving data, but the nature of the data being sent/received is completely up to the web page and server - it's basically another form of TCP on top of TCP. Implementing this protocol and the means by which web pages can use it will help expand Servo's capabilities and expose any latent architectural problems with regards to networking.

**Initial step**: Build Servo, create a new WebSocket interface (it can be completely empty to start (ie. `interface WebSocket {};`)) and corresponding Rust implementation, and make sure it builds again.

* [Create and implement the WebSocket interface](https://github.com/servo/servo/wiki/Adding-a-new-WebIDL-binding); comment out anything that causes a Python error from CodegenRust.py (such as the optional second constructor argument and the `Exposed` annotation), and comment out the `send()` methods that don't take a DOMString argument.
* Focus on the [constructor](http://www.whatwg.org/specs/web-apps/current-work/multipage/comms.html#dom-websocket) (which returns a new `WebSocket` object) and initiating a basic connection to a server following §4.1 of the [protocol spec](http://tools.ietf.org/html/rfc6455#section-4.1) (create a new HTTP request that include the `Upgrade: websocket` header, using the [resource task](http://mxr.mozilla.org/servo/source/components/net/resource_task.rs#147))
* Make the `stream` member of the `BufferedResponse` in `rust-http` public to enable writing further data to the original connection socket
* Implement connection closing per the spec, and implement the `close` method on the API, along with the `onopen` and `onclose` events
* Implement sending simple short strings that fit within a [single frame](http://tools.ietf.org/html/rfc6455#section-5.2) of the protocol
* Implement receiving simple data and the `onmessage` event
* Implement sending fragmented payloads across multiple frames of the protocol
* Pass [tests](https://github.com/servo/web-platform-tests/tree/servo/websockets)