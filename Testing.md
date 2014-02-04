Servo has a test suite which runs on every reviewed pull request, via [bors-servo](https://github.com/bors-servo) and the [buildbot](http://servo-buildbot.pub.build.mozilla.org/).

You can run the test suite yourself through these `make` targets:

* `make check-content`: Loads the pages from `src/test/html/content/` inside headless Servo instances.  These contain JavaScript to exercise various parts of our DOM implementation and its JavaScript bindings.
* `make check-ref`: Renders pages from `src/test/ref/` to image files.  These come in pairs which use different HTML/CSS that should render identically (e.g. `<b>` versus `<strong>`).  The test harness will compare the image files to make sure they match.  This isn't quite working at the moment (see for example [#1178](https://github.com/mozilla/servo/issues/1178)).
* `make check`: Runs unit tests (functions tagged with `#[test]`) inside Servo and its dependencies.  May also run ref or content tests depending on your platform.

## Reftests

Reftests should ideally avoid using simple image baselines, but should attempt to actually render a page in two different manners, in order to avoid platform-specific rendering issues. There are more guidelines from Gecko (which we based ours on) on the [devnet page](https://developer.mozilla.org/en-US/docs/Creating_reftest-based_unit_tests).