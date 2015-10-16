# Dromaeo

## Running all the tests

Benchmarking should be done with a release build:

    ./mach build --release

There is a test runner which downloads and runs all the Dromaeo tests in headless mode:

    ./mach test-dromaeo

Once the tests are downloaded locally, you can run them inside servo:

    ./target/release/servo tests/dromaeo/dromaeo/web/index.html

## Running a single test

Before running individual tests, you need to create the test harness:

    cp tests/dromaeo/dromaeo/web/htmlrunner.js tests/dromaeo/dromaeo/

The default test harness runs test once. If you want to run each test more than once (and you probably do) then edit tests/dromaeo/dromaeo/web/htmlrunner.js, for example:

    var startTest = parent.startTest || function(){};
    var test = parent.test || function(name, fn){ 
      console.log(name);
      for (var i=0; i<1000; i++) { fn(); }
    };
    var endTest = parent.endTest || function(){};
    var prep = parent.prep || function(fn){ fn(); };

You can then run individual test pages, for example:

    ./target/release/servo --exit tests/dromaeo/dromaeo/tests/dom-traverse.html 

## Profiling with google-perftools

On a Debian-based system, install the google perftools package:

    sudo apt-get install google-perftools

Run servo on a test page with the profiling library:

    LD_PRELOAD=/usr/lib/libprofiler.so.0 \
    CPUPROFILE=/tmp/servo-cpu.log \
    target/release/servo --exit tests/dromaeo/dromaeo/tests/dom-traverse.html

Generate a call graph from the log:

    google-pprof --svg --focus=dom target/release/servo-original \
    /tmp/servo-cpu.log > /tmp/servo-cpu.svg

The flag --focus=dom filters the call graph to only show calls involving the dom namespace.

## Core DOM performance

Servo and Firefox running the DOM Core tests:

<a href="http://i.imgur.com/kycQy5B.png"><img src="http://i.imgur.com/kycQy5B.png" alt="Dromaeo DOM Core results for Servo" height="400px"></a>
<a href="http://i.imgur.com/2nTtUVk.png"><img src="http://i.imgur.com/2nTtUVk.png" alt="Dromaeo DOM Core results for Firefox" height="400px"></a>

Speculating about the cases where Firefox is getting significantly better performance:

* getAttribute: a difference this significant is probably due to JIT optimization in Spidermonkey, resulting in the attribute read being hoisted out of the loop. 

* DOM Query: the implementation of HTMLCollection could benefit from caching to avoid traversing the document tree on every access (the problem here is triggering cache invalidation when the DOM is modified). (See https://github.com/servo/servo/issues/1916 and https://github.com/servo/servo/issues/3381).

* DOM Traversal: From looking at the call graph, a surprising amount of time is spent in item and len. The issue with len appears to be rooting, since everything else compiles to a field access:

<a href="http://i.imgur.com/xXaqB1G.gif"><img src="http://i.imgur.com/xXaqB1G.gif" alt="Dromaeo dom-traverse call graph" height="400px"></a>

