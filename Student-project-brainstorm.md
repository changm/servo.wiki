These project ideas are still being fleshed out and investigated to see if they're reasonable.

## Needs more information/refining:
* https://twitter.com/Argorak/status/691628483248820224 - some kind of embedding that focuses on grouping related, useful features together for independence and loose-coupling. Maybe CEF? Maybe Rust?
* "using userscripts to sniff out what features we need for websites to work via Proxy and whatnot"
* https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas
* web assembly (although it's still early days over at https://github.com/asajeffrey/wasm)
* web specification documents that allow shared, persistent annotations
* graphical diff viewer for web specifications
* webanimation
* build benchmarking tools for measuring http cache performance
* create a [devtools client test harness](https://github.com/servo/servo/issues/5971) and tests for devtools server

## Investigate to determine viability:
* make AreWeSlimYet run with Servo
* incomplete 2D canvas APIs
 * hit regions, text APIs, Path2D, ImageBitmap (promises...), width/height, dashed lines, arcTo/ellipse
* improve blob/file support - object url store, filelist, `<input type="file">` support ([dialogs](https://github.com/mlabbe/nativefiledialog)), FileReaderSync...
* IndexedDB
* [CustomElements](https://w3c.github.io/webcomponents/spec/custom/)