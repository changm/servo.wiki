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

<a href="http://i.imgur.com/xXaqB1G.gif"><img src="http://i.imgur.com/xXaqB1G.gif" alt="Dromaeo dom-traverse call graph" width="200px"></a>

## Core DOM performance
