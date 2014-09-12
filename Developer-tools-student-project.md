# Expand the developer tools implementation

* Make the constellation send the devtools server the `ServerExitMsg` on shutdown
* Move all devtools-related event handling from script_task.rs into a separate devtools.rs
* Implement the [`modifyAttributes`](http://mxr.mozilla.org/mozilla-central/source/toolkit/devtools/server/actors/inspector.js#568) client->server message that updates the attribute names and values for a DOM node (add a handler in the devtools inspector actor; make it send a message to the script task; have the script task handle it appropriately)
* Make the `getCachedMessages` message synchronously fetch (nonexistent) cached messages from the script task
* Create a new JS error reporter that logs the error ([e.g.](https://github.com/servo/rust-mozjs/blob/master/src/rust.rs#L164)) and notifies the script task about the error (use `JS_GetGlobalObject` and `global_object_for_js_object` to get access to the right `Window` to reach the script task)
* Make the script task recognize when to buffer messages and when to send them directly to devtools (use the `startListeners`/`stopListeners` messages from Firefox to trigger this behaviour)
* Add support for separated client reading and writing - create a hashtable of pipeline IDs to actor names, and store a clone of the TCPStream in the console actor  
* Implement the `consoleAPICall` message from server->client when a JS error is reported from the script task. When a message arrives with a pipeline ID, find the tab actor in the hashtable, get the console actor, and have it send a message to the client with the error details.
