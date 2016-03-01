Contact: Manish Goregaokar (Manishearth, manishearth@gmail.com), Josh Matthews (jdm, josh@joshmatthews.net).

This project will be focused on implementing the JS API portion of [Fetch API](https://fetch.spec.whatwg.org/#fetch-api) in Servo, which is used to retrieve network resources using a new JS technology called [Promises](https://developer.mozilla.org/en/docs/Web/JavaScript/Reference/Global_Objects/Promise).

## Project breakdown

* Implementing the basic `fetch` function and wiring it up to the existing implementation of the underlying network API
* Implementing any missing DOM APIs from the specification (Request, Response, Headers, etc.)
* Diagnosing and fixing test failures from the [existing testsuite](https://github.com/w3c/web-platform-tests/tree/master/fetch/api)
* Writing new tests

Specification:
* https://fetch.spec.whatwg.org

Reference:
* https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API

Existing network API:
* https://github.com/servo/servo/tree/master/components/net/fetch

Documentation for adding new DOM APIs:
* http://doc.servo.org/servo/script/dom/index.html#adding-a-new-dom-interface

## Suggestions for preparation

(Feel free to ask questions in #servo on [irc.mozilla.org](https://wiki.mozilla.org/IRC), or our [mailing list](https://www.mozilla.org/en-US/about/forums/#dev-servo)!)

* Read the existing `fetch/` code; try to understand it and its relation to the rest of the Fetch spec
* Gain experience using Rust by [solving an easy DOM issue](https://github.com/servo/servo/issues?q=is%3Aopen+label%3AA-content%2Fdom+label%3AE-easy). Please leave a comment saying that you're working on it.