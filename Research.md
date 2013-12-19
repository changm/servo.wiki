This page is intended to capture some of the open problems currently under investigation, either here or with one of our collaborators.

## Parallelism

We propose taking advantage of the parallel hardware available to us today and the increasing trend, particularly on mobile processors. But, is that useful?

### What is the page perf breakdown today for top sites?

We'd like to break down top sites. e.g., ala [HOTPAR 12](http://www.cs.illinois.edu/homes/mai4/pubs/adrenaline-hotpar12-paper.pdf), into Javascript, Networking, Windowing/Painting, Parsing, Render, Layout, CSS, and other.

### In those areas, how much parallelism is available?

In areas we are trying to parallelize, particularly rendering, layout, and CSS, how much is available? Use Work/Span [video](http://vimeo.com/16541324) [slides](http://www.cs.cmu.edu/~blelloch/papers/ICFP10.pdf) parallelism analysis based on looking at the longest sequential dependency chain to both identify (for feedback to page authors) and characterize maximum available speedup.

## Power

Lots of research has already been done on reducing power consumption in browsers, particularly in the mobile space. The pre-fetch tricks for network access are widespread, and at this point power is split evenly [display, CPU, radio](http://users.eecs.northwestern.edu/~msw978/resources/jsslow.pdf). How can we reduce CPU further?

### How does the power consumption of multiple cores at low freq. compare to one core full-blast? Mobile vs. desktop?

## Correctness

### Right now, incremental reflow is often wrong. Can we do better?

## Safety

We have Rust in place for many of our memory safety-related issues.

### How can we better manage the JS-to-Rust interactions and GC integration?