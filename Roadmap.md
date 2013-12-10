There are two immediate goals for Servo:

* _Demonstrate good performance at tasks that are hard for other engines._ Servo aims to have better latency and throughput than existing engines in modern workloads. We need to identify these scenarios, create test cases, and orient our work towards implementing them. Latency is particularly important for user experience demos; throughput is good for benchmarks.
* _Implement the entire Servo architecture._ In order to be a believable, we need to render most web pages faithfully with all of our major architectural pieces implemented.

## Milestones / Releases

We are currently still working on the first numbered release, [[Version 0.1]]. That release will be gated on features that support the two goals above, and subsequent releases will be time based.

## In progress

### Acid2 support
* [Acid2 tracking issue](https://github.com/mozilla/servo/issues/1366)

### Acid3 support
* [Acid3 tracking issue](https://github.com/mozilla/servo/issues/1233)

### Layout

* Incremental flow tree construction ([notes](https://github.com/mozilla/servo/wiki/Incremental-flow-tree-construction))
* Display list based invalidation (DLBI)
* Parallel CSS matching [#1319]https://github.com/mozilla/servo/issues/1319)
* [Parallel flow tree construction] (https://github.com/mozilla/servo/issues/1332)

### Android support

* Missing functionality
* Rust support for testing ARM code
* Servo buildbot support for cross-compiling
* Servo testing support for Android

### Content

* Parallel tokenizing [#1009](https://github.com/mozilla/servo/issues/1009)
* Upgrade JavaScript. Requires Rust support for linking against C++ libraries.
* Implement [bindings](https://github.com/mozilla/servo/wiki/Priority-of-dom-bindings )
* [String interning](https://github.com/mozilla/servo/issues/1153)
* [Replace the HTML parser](https://github.com/mozilla/servo/issues/1289)

### Graphics

* Multiprocess

### Infrastructure

* Replace build with cmake
* Enable ref tests on all platforms
* Enable content tests on Linux [#1336](https://github.com/mozilla/servo/issues/1336)
* Shutdown issues [#1097](https://github.com/mozilla/servo/issues/1097)
* NVidia issues [#1185](https://github.com/mozilla/servo/issues/1185), [#668](https://github.com/mozilla/servo/issues/668)

## Later

### Embedding

### Layout

* Flexbox

### Content

* CSS transitions / web animations

### Windows

### Benchmarks

* Ideas [[here|Benchmarks]], though we'd like to be more layout-focused than JS-focused.

