# Expand the developer tools implementation

**Background information**: Firefox supports *[remote developer tools](https://developer.mozilla.org/en-US/docs/Tools/Remote_Debugging)* - ie. communicating with an arbitrary server that implements a protocol for exposing information about web content. Servo implements a very basic developer tools server that currently supports executing JS remotely and investigating the DOM tree in the document inspector. We want to expand these capabilities by allowing remote modification of the DOM tree, better JS console integration (exposing historical and real-time exceptions), and enabling server->client messages that are not responses to client->server messages.

**Initial step**: Build Servo, run it on a webpage with the `--devtools` argument, connect to it from a recent version of Firefox (see [docs](https://developer.mozilla.org/en-US/docs/Tools/Remote_Debugging/Thunderbird) about configuring Firefox for this), and experiment with the document inspector and web consoles. 

* Implement the [`modifyAttributes`](http://mxr.mozilla.org/mozilla-central/source/toolkit/devtools/server/actors/inspector.js#632) client->server message that updates the attribute names and values for a DOM node (add a handler in the devtools inspector actor; make it send a message to the script task; have the script task handle it appropriately)
* Make the `getCachedMessages` message synchronously fetch (nonexistent) cached messages from the script task
* Implement the `consoleAPICall` message from server->client when a JS error is reported from the script task. When a message arrives with a pipeline ID, find the tab actor in the hashtable, get the console actor, and have it send a message to the client with the error details.
* HTTP logging
* CORS errors