Servo has a test suite which runs on every reviewed pull request, via [bors-servo](https://github.com/bors-servo) and the [buildbot](http://build.servo.org/). It uses Mozilla's Mach system to run the tests.

You can run the test suite yourself through these `./mach` commands:

* `./mach test`: Runs all the Servo tests. 
* `./mach test-unit`: Runs unit tests (functions tagged with `#[test]`) inside Servo and its dependencies.  May also run ref or content tests depending on your platform.
* `./mach test-wpt`: Runs the [web platform tests](https://github.com/w3c/web-platform-tests) on Servo. [More information](https://github.com/mozilla/servo/wiki/Running-Web-Platform-Tests-on-Servo)
* `./mach test-css` Runs a subset of the [CSS WG tests](http://www.w3.org/Style/CSS/Test/) (mostly reftests) on Servo. Uses the same harnesses as the web-platform-tests and the further information there still applies.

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
