To maximize parallelism gains, it might be useful to make new asynchronous versions of DOM APIs.

For example, getBoundingClientRect is synchronous, but may not need to be.

The Blink team has been discussing some [similar things](https://docs.google.com/document/d/1A3cxhZg2aktJeSGt0P-8KrA4WyG1c8LlPomQflaQs8s/edit), such as making an async innerHTML.