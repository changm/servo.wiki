## Overview and goals

Servo is a research project to develop a new parallel web browser engine. It has two primary goals: to prevent common, exploitable security errors using strong, static typing; and to design an architecture that takes advantage of parallelism at many levels. Servo is explicitly not aiming to create a full web browser - it is focused on just the engine, not the chrome.

To those ends Servo is written in [Rust][http://rust-lang.org], a new language designed specifically with Servo's requirements in mind. Rust provides a strong type system, task-based parallelism, and data-race freedom.

Some more specific near-term goals:

* Task-based architecture - major components in the system should be factored into actors with isolated heaps. This alone will provide some incidental parallelism, but more importantly will force the system to be decomposed types and interfaces that are most amenable to future parallel research.
* JavaScript and layout run in parallel
* Multiprocess architecture

## The task architecture

Each [engine] instance can for now be thought of as a single tab or window, and manages a pipeline of tasks that accepts input, runs JavaScript against the DOM, performs layout, builds display lists, renders display lists to tiles and finally composites the final image to a surface.

The pipeline consists of several tasks:

* [Content] - 

[engine]: https://github.com/mozilla/servo/blob/master/src/servo/engine.rs
[content]: https://github.com/mozilla/servo/blob/master/src/servo/content/content_task.rs
