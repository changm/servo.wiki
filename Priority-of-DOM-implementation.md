* [querySelector/querySelectorAll](https://github.com/mozilla/servo/issues/851) - stepping stone to jQuery and its testsuite
* [HTMLElement.style](https://github.com/mozilla/servo/issues/1721) - extremely common for dynamic style modifications
* [inline event handlers](https://github.com/mozilla/servo/issues/1238) (ie. document.body.onload = foo, `<body onload="foo()">`) - used by jQuery, very common in general
* [Document load tracking](https://github.com/mozilla/servo/issues/1416) - this limits our ability to reliably test pages and run automated tests
* get basic iframes working again - they're pretty important
* [scriptable iframe content](https://github.com/mozilla/servo/issues/2120) (iframe.contentDocument.body, window.frameElement) - no data suggesting how important this is, just gut instinct