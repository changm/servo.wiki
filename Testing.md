Servo has a test suite which runs on every reviewed pull request, via [bors-servo](https://github.com/bors-servo) and the [buildbot](http://servo-buildbot.pub.build.mozilla.org/). It uses Mozilla's Mach system to run the tests.

You can run the test suite yourself through these `./mach` commands:

* `./mach test`: Runs all the Servo tests. 
* `./mach test-ref`: Renders pages from `src/test/ref/` to image files using CPU and then GPU rendering.  These come in pairs which use different HTML/CSS that should render identically.  The test harness will compare the image files to make sure they match.
* `./mach test-ref --kind cpu`: The same as `./mach test-ref`, but only using the CPU.
* `./mach test-ref --kind gpu`: The same as `./mach test-ref`, but only using the GPU.
* `./mach test-unit`: Runs unit tests (functions tagged with `#[test]`) inside Servo and its dependencies.  May also run ref or content tests depending on your platform.
* `./mach test-wpt`: Runs the [web platform tests](https://github.com/w3c/web-platform-tests) on Servo. [More information](https://github.com/mozilla/servo/wiki/Running-Web-Platform-Tests-on-Servo)
* `./mach test-css` Runs a subset of the [CSS WG tests](http://www.w3.org/Style/CSS/Test/) (mostly reftests) on Servo. Uses the same harnesses as the web-platform-tests and the further information there still applies.

## Reftests

Reftests should ideally avoid using simple image baselines, but should attempt to actually render a page in two different manners, in order to avoid platform-specific rendering issues. There are more guidelines from Gecko (which we based ours on) on the [devnet page](https://developer.mozilla.org/en-US/docs/Creating_reftest-based_unit_tests).

The list of reftests is [`tests/ref/basic.list`](https://github.com/servo/servo/blob/master/tests/ref/basic.list). Aside from a few commented-out lines, this file gives pairs of HTML files (within [`tests/ref/`](https://github.com/servo/servo/blob/master/tests/ref/)) which are supposed to render exactly the same, pixel for pixel.  

For example we check ([`font_size.html`](https://github.com/servo/servo/blob/master/tests/ref/font_size.html), [`font_size_ref.html`](https://github.com/servo/servo/blob/master/tests/ref/font_size_ref.html))
 that

~~~ .html
<!DOCTYPE html>
<title>font-size (issues #1435, #3417)</title>
<body style="font-size: 20px">
<p style="font-size: 24pt">24pt is 32px.
<p style="font-size: 2em">2em is 40px.
<p style="font-size: 200%">200% is 40px.
<p style="font-size: smaller">smaller is 17px.
<p style="font-size: larger">larger is 24px.
<p style="font-size: xx-small">xx-small is 9.6px.
<p style="font-size: x-small">x-small is 12px.
<p style="font-size: small">small is 14.2222…px.
<p style="font-size: medium">medium is 16px.
<p style="font-size: large">large is 19.2px.
<p style="font-size: x-large">x-large is 24px.
<p style="font-size: xx-large">xx-large is 32px.
~~~

is the same as

~~~ .html
<!DOCTYPE html>
<title>font-size (issues #1435, #3417)</title>
<body>
<p style="font-size: 32px">24pt is 32px.
<p style="font-size: 40px">2em is 40px.
<p style="font-size: 40px">200% is 40px.
<p style="font-size: 17px">smaller is 17px.
<p style="font-size: 24px">larger is 24px.
<p style="font-size: 9.6px">xx-small is 9.6px.
<p style="font-size: 12px">x-small is 12px.
<p style="font-size: 14.2222222222222222222222222222px">small is 14.2222…px.
<p style="font-size: 16px">medium is 16px.
<p style="font-size: 19.2px">large is 19.2px.
<p style="font-size: 24px">x-large is 24px.
<p style="font-size: 32px">xx-large is 32px.
~~~

`!=` assertions are also supported.

For new tests, you can add new pairs of files, or ideally a single new file that uses an existing one as reference.  If you're adding a regression test for a bug, make sure the test fails on the buggy code if you can.

## Assign a Temporary Hostfile for Testing
  In some tests (e.g. wpt tests), you need to use a hostfile to translate testing domain names to real IPs. For example, translating `wpt1.testserver.com` to `127.0.0.1`. But you may not have the permission to change the system hostfile in a shared server. Instead, you can assign a temporary hostfile using the `HOST_FILE` environment variable.

First, create a hostfile, say `/tmp/hostfile.txt`, in the following format `ip<single space>hostname<new line>`. For example:
~~~
127.0.0.1 wpt1.testserver.com
127.0.0.1 wpt2.testserver.com
~~~
Then, set the `HOST_FILE` environment variable as the absolute path to the hostfile.
~~~bash
export HOST_FILE=/tmp/hostfile.txt
~~~
Now, if you open http://wpt1.testserver.com in servo, you will go to http://127.0.0.1 directly.
