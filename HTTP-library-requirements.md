Servo has some unique requirements when it comes to interacting with the networking stack.

* Raw byte access to HTTP header content
  * for XHR’s `setRequestHeader` and `getResponseHeader` methods
  * Most of the Fetch spec deals with raw headers.
* Raw access to the original socket for WebSockets
  * the initial connection is an HTTP request to the server with the `Upgrade` field present, and subsequent non-HTTP communication on the same socket proceeds after the server's response is received
* Must be as liberal as possible in accepting data, because the physical world is so made that it provides the capability to computers to send arbitrary bytes sequences to one another.