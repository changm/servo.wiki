Servo should have benchmarks in order to compare our performance against shipping browsers and to make sure our experiments lead in fruitful directions. These benchmarks should exercise enough features that they are not toy examples and should also exercise paths that are relevant to our research.

## Research Areas to Measure

These are the things we want to measure, both for clock time and for parallelism.

* General layout performance
* DOM manipulation (JS -> Rust -> JS roundtrips)
* Memory usage
 * of DOM
 * of CSS selector matching

## Specific Benchmarks

These are some benchmarks other browsers use. Perhaps some of these are reasonable for the above. Most benchmarks seem to be overly focused on JS engine performance.

* [Octane](https://developers.google.com/octane/): seems too focused on JS engine, but perhaps PDF.js benchmark is relevant due to it using canvas DOM APIs heavily
* [Dromaeo](https://wiki.mozilla.org/Dromaeo): specifically the DOM performance tests
* [FutureMark's Peacekeeper](http://peacekeeper.futuremark.com): has dom performance tests and other things like WebGL that aren't specifically just JS engine
* [Kraken](https://blog.mozilla.org/blog/2010/09/14/release-the-kraken-2/): can't find info on what this contains, but claims to be real workloads, so probably not exclusively JS
* [GUIMark 2](http://www.craftymind.com/guimark2/): graphics related tests
* [BrowserMark](http://browsermark.rightware.com): seems to test a wide variety of things
* [canvas performance test](http://www.smashcat.org/av/canvas_test/)
* [WebVizBench](http://webvizbench.com/Default.htm?skipdetect): seems to test WebGL rendering
* [HTML5 benchmark](http://html5-benchmark.com/): mainly testing GC pauses during canvas operations
* [CSS parsing microbenchmark](https://bugzilla.mozilla.org/show_bug.cgi?id=498559)
* [CanvasMark](http://www.kevs3d.co.uk/dev/canvasmark/)
* [WebGL Performance Benchmark](http://luic.github.io/WebGL-Performance-Benchmark/)
* [renderperf3](http://www.scirra.com/labs/renderperf3/): WebGL benchmark
* [RoboHornet](http://www.robohornet.org/): lots of DOM api benchmarks
* [Speedometer](https://www.webkit.org/blog/3395/speedometer-benchmark-for-web-app-responsiveness/)

## Libraries

* [benchmark.js](http://benchmarkjs.com/)

## References and Resources

* http://www.tomshardware.com/reviews/chrome-27-firefox-21-opera-next,3534.html
* http://trac.webkit.org/wiki/JavaScript%20and%20DOM%20Benchmarks
* https://groups.google.com/a/chromium.org/forum/#!topic/blink-dev/-R47hzmkdig