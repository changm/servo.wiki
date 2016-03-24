Contact: Josh Matthews (jdm, josh@joshmatthews.net)

The goal of this project is to implement some important building blocks required for the [ServiceWorker](https://slightlyoff.github.io/ServiceWorker/spec/service_worker/) API. Due to the API's size and complexity, this project is focused on the parts of the specification that revolve around intercepting network requests.

## Project breakdown

* Implement the missing [handle fetch](https://fetch.spec.whatwg.org/#concept-http-fetch) integration for the Fetch implementation, and add unit tests
* Implement logic for marking a service worker as registered and determining if a given HTTP request should be controlled by a worker or not
* Allow script event loops to be notified that a [FetchEvent](https://slightlyoff.github.io/ServiceWorker/spec/service_worker/#fetch-event-section) should be dispatched to an appropriate worker, and create a mechanism allowing the result to be propagated back to the network request
* Create infrastructure for sharing workers between multiple pages

Specifications:
* [ServiceWorker](https://slightlyoff.github.io/ServiceWorker/spec/service_worker/)
* [Fetch](https://fetch.spec.whatwg.org/)

Reference:
http://www.html5rocks.com/en/tutorials/service-worker/introduction/

Current implementation:
* https://github.com/servo/servo/blob/master/components/net/fetch/methods.rs (currently missing integration with `handle fetch` from SW specification)
* https://github.com/servo/servo/blob/master/components/script/dom/worker.rs
* https://github.com/servo/servo/blob/master/components/script/dom/dedicatedworkerglobalscope.rs (implementation of [Web Worker](https://html.spec.whatwg.org/multipage/workers.html#workers) API)
* https://github.com/servo/servo/blob/master/components/script/dom/webidls/Worker.webidl
* https://github.com/servo/servo/blob/master/components/script/dom/webidls/DedicatedWorkerGlobalScope.webidl

## Suggestions for preparation

(Feel free to ask questions in #servo on [irc.mozilla.org](https://wiki.mozilla.org/IRC), or our [mailing list](https://www.mozilla.org/en-US/about/forums/#dev-servo)!)

* Read the existing Fetch and DedicatedWorkerGlobalScope; try to understand it and its relation to the specifications; as well as how WebIDL works
* Gain experience using Rust by [solving an easy DOM issue](https://github.com/servo/servo/issues?q=is%3Aopen+label%3AA-content%2Fdom+label%3AE-easy). Please leave a comment saying that you're working on it.