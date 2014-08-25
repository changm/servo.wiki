The [web platform tests](https://github.com/w3c/web-platform-tests) are now integrated with Servo.

The easiest way to run them is to use `make check-wpt`. This will run all the DOM contenttests (reftests are not yet supported)  and log output to stdout.

To have more control on the tests that are run, you can pass extra arguments through the `WPTARGS` environment variable. Possible options are:

 * `--include`, to specify which test(s) to run. For example, `--include=/dom` runs all the DOM tests, `--include=/dom/errors` runs all the DOM error tests and `--include=/dom/errors/DOMException-constants.html` runs a specific test.
 * `--processes` The number of parallel processes to use (default 1). The runner is able to spawn multiple instances of Servo simultaenously to run various tests in parallel for more efficiency (especially on multi-core processors)


Every time the code is modified to pass a few tests, try to re-run `make check-wpt` and check-in the new contents of `src/test/wpt/metadata`. This updates the expected test results.


To render the test results  you can take a log of the output of `run.py` and pass it to [render.py](https://github.com/jgraham/structured-render). Use the `--html` option for HTML output ([example](http://lists.w3.org/Archives/Public/www-archive/2014Apr/att-0027/servo.html), and `--show-children` if you want the output to include subtests.

It is also possible to source the virtualenv manually by running `source build/_virtualenv/bin/activate` in the build directory (the virtualenv won't work until you have run `make check-wpt` at least once until the point where the tests start), and run `python src/test/wpt/run.py` with the desired arguments. Note that you'll need to pass the `--config srcdir/src/test/wpt/config.ini` argument.

##Running the server separately
Sometimes you might want to simply run the wpt test with the server, without any of the extra logging. This is especially useful if you want to debug the test with `gdb`.

For this, make sure that you have the virtualenv under `build/_virtualenv`. This is automatically created the first time you run `make check-wpt`

Now, add the following to your hosts file:

```
127.0.0.1	www.web-platform.test
127.0.0.1	www1.web-platform.test
127.0.0.1	www2.web-platform.test
127.0.0.1	web-platform.test
127.0.0.1	xn--n8j6ds53lwwkrqhv28a.web-platform.test
127.0.0.1	xn--lve-6lad.web-platform.test
```

and run `python serve.py` from `src/tests/wpt/web-platform-tests`. This will start serving up the files, including the dynamic pages like [`content.py`](https://github.com/w3c/web-platform-tests/blob/master/XMLHttpRequest/resources/content.py) from `XMLHttpRequest/`.

Now the files will be served on localhost on port `8000` and some others. Using `./servo web-platform.test:8000/path/to/test` or `./servo localhost:8000/path/to/test` should work.