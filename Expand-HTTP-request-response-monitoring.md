# Expand HTTP request/response monitoring

**Background information**: Firefox supports *[remote developer tools](https://developer.mozilla.org/en-US/docs/Tools/Remote_Debugging)* - ie. communicating with an arbitrary server that implements a protocol for exposing information about web content. Servo implements a very basic developer tools server that currently supports executing JS remotely and investigating the DOM tree in the document inspector. We want to expand these capabilities by exposing further information about HTTP requests and responses that web content initiates.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* find an interesting site that doesn't crash Servo and [attach the developer tools](https://github.com/servo/servo/wiki/Devtools); look for network requests that are logged when navigating, for example.
