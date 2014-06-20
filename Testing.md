Servo has a test suite which runs on every reviewed pull request, via [bors-servo](https://github.com/bors-servo) and the [buildbot](http://servo-buildbot.pub.build.mozilla.org/).

You can run the test suite yourself through these `make` targets:

* `make check-content`: Loads the pages from `src/test/html/content/` inside headless Servo instances.  These contain JavaScript to exercise various parts of our DOM implementation and its JavaScript bindings.
* `make check-ref`: Renders pages from `src/test/ref/` to image files using CPU and then GPU rendering.  These come in pairs which use different HTML/CSS that should render identically.  The test harness will compare the image files to make sure they match.
* `make check-ref-cpu`: Performs the same as `make check-ref`, but only using CPU rendering.
* `make check-ref-gpu`: Performs the same as `make check-ref`, but only using GPU rendering.
* `make check-wpt`: Runs the [web platform tests](https://github.com/w3c/web-platform-tests) on Servo. [More information](https://github.com/mozilla/servo/wiki/Running-Web-Platform-Tests-on-Servo)
* `make check`: Runs unit tests (functions tagged with `#[test]`) inside Servo and its dependencies.  May also run ref or content tests depending on your platform.

## Reftests

Reftests should ideally avoid using simple image baselines, but should attempt to actually render a page in two different manners, in order to avoid platform-specific rendering issues. There are more guidelines from Gecko (which we based ours on) on the [devnet page](https://developer.mozilla.org/en-US/docs/Creating_reftest-based_unit_tests).

The list of reftests is [`src/test/ref/basic.list`](https://github.com/mozilla/servo/blob/master/src/test/ref/basic.list).  Aside from a few commented-out lines, this file gives pairs of HTML files (within [`src/test/ref/`](https://github.com/mozilla/servo/tree/master/src/test/ref)) which are supposed to render exactly the same, pixel for pixel.  For example we check ([`font_size_em.html`](https://github.com/mozilla/servo/blob/master/src/test/ref/font_size_em.html), [`font_size_em_ref.html`](https://github.com/mozilla/servo/blob/master/src/test/ref/font_size_em_ref.html))
 that

~~~ .css
body { font-size: 20px; }
p { font-size: 2em; }
~~~

is the same as

~~~ .css
p { font-size: 40px; }
~~~

`!=` assertions are also supported.

For new tests, you can add new pairs of files, or ideally a single new file that uses an existing one as reference.  If you're adding a regression test for a bug, make sure the test fails on the buggy code if you can.