There are two overarching goals for Servo in 2014:

* _Demonstrate better performance than other engines._ Servo aims to have significantly better latency and throughput than existing engines.
* _Implement the entire Servo architecture._ In order to be convincing, we need to render most web pages faithfully with all of our major architectural pieces implemented.

This roadmap outlines our 2014 planning and highlights both the rough goals for each quarter as well as some of the biggest feature items we hope work with our partners and the community to deliver in those quarters. It does not go into too many details, infrastructure work, product plans, etc.

## Q1 goal: browsing wikipedia

* Pass ACID2
* Implement JSManaged (done)
* Incremental layout
* Parallel layout
* HiDPI mode
* W3C platform tests
* dromaeo CSS benchmark
* Nightly builds
* Android buildbot support

## Q2 goal: support basic webapps

* Pass ACID3 (requires many features, including forms and SVG)
* xmlhttprequest
* compiler trace hooks (for javascript support)
* webgl
* bidi
* writing modes
* DLBI
* CSSOM
* viewport-only display lists
* embedding
* visualization support
* html5 parser

## Q3 goal: feature growth & architecture tests

* flexbox
* fragments
* TLS/SSL
* caching
* cross-language inlining (for javascript)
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