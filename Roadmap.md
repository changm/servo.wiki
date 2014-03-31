There are two overarching goals for Servo in 2014:

* _Demonstrate better performance than other engines._ Servo aims to have significantly better latency and throughput than existing engines.
* _Implement the entire Servo architecture._ In order to be convincing, we need to render most web pages faithfully with all of our major architectural pieces implemented.

This roadmap outlines our 2014 planning and highlights both the rough goals for each quarter as well as some of the biggest feature items we hope work with our partners and the community to deliver in those quarters. It does not go into too many details, infrastructure work, product plans, etc.

## Q1 goal: browsing wikipedia

* Pass ACID2 (done)
* Implement JSManaged (done)
* Parallel layout (done)

## Q2 goal: support basic webapps

* xmlhttprequest
* cross-language inlining + SpiderMonkey upgrade
* webgl
* HiDPI mode
* Vertical writing modes
* BiDi
* Pagination
* Embedding
* Incremental layout
* HTML5 parser
* COW DOM
* Scrolling / pinch-zoom, esp. on Android
* W3C platform tests
* CSS WG tests <http://test.csswg.org/suites/css2.1/20110323/html4/toc.html>
* Android buildbot support
* Visualization support?

## Q3 goal: feature growth & architecture tests

* flexbox
* CSS - many features, per CSS tests
* DOM - many features, per web platform tests
* TLS/SSL
* caching
* canvas
* web animations


## Q4 goal: dogfoodable

* multiprocess
* browser shell
* multimedia
* sandboxing
* addons
* prefs
* bookmarks
* history
* cookies
* dev tools