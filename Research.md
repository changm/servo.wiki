## Parallelism

We propose taking advantage of the parallel hardware available to us today and the increasing trend, particularly on mobile processors. But, is that useful?

### What is the page perf breakdown today for top sites?

TODO: break down top sites. e.g., ala [http://www.cs.illinois.edu/homes/mai4/pubs/adrenaline-hotpar12-paper.pdf](HOTPAR 12), into Javascript, OS, Render, Layout, CSS, and Other.

### In those areas, how much parallelism is available?

In areas we are trying to parallelize, particularly rendering, layout, and CSS, how much is available? Use Work/Span parallelism analysis based on looking at the longest sequential dependency chain to both identify (for feedback to page authors) and characterize maximum available speedup.

## Power

Lots of research has already been done on reducing power consumption in browsers, particularly in the mobile space. The pre-fetch tricks for network access are widespread, and at this point power is split evenly [http://users.eecs.northwestern.edu/~msw978/resources/jsslow.pdf](display, CPU, radio). How can we reduce CPU further?

### How does the power consumption of multiple cores at low freq. compare to one core full-blast? Mobile vs. desktop?