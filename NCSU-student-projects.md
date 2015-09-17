All of these projects will require reading and writing [Rust](http://rust-lang.org/) code; see the language [guide](https://doc.rust-lang.org/nightly/book/) for an introduction. It will also often be useful to be able to read and write simple HTML/JS for understanding existing automated tests and writing your own. More documentation about Rust can be found at the [documentation hub](https://doc.rust-lang.org/nightly/index.html), and live technical support is available on [IRC](https://wiki.mozilla.org/IRC) in the #rust channel. Servo has its own [documentation](http://doc.servo.org/), too.

For any project, if you are encountering general language-related problems (e.g. compiler errors that don't make sense), consider asking for help in #rust, or in [r/rust](http://www.reddit.com/r/rust) on Reddit, or the friendly [users.rust-lang.org](http://users.rust-lang.org/) discussion forum.

For Servo-specific questions (where code is located; system architecture; questions about the projects; etc.) the [#servo IRC channel](https://wiki.mozilla.org/IRC) and the [dev-servo mailing list](https://www.mozilla.org/en-US/about/forums/#dev-servo) are excellent places to seek more help. As a last resort, you can always email the [project coordinator](mailto:josh@joshmatthews.net). Please read our guide to [contributing](https://github.com/servo/servo/blob/master/CONTRIBUTING.md) for best practices in using Git and making pull requests to the project.

Definitely:
* [report CSS errors to the devtools, both stored and live](https://github.com/servo/servo/wiki/CSS-parse-error-reporting)
* [improve HTTP monitoring devtool support](https://github.com/servo/servo/wiki/Expand-HTTP-request-response-monitoring)
* [integrate XML5 parser](https://github.com/servo/servo/wiki/Integrate-xml5ever)
* [implement support for missing XMLHttpRequest APIs](https://github.com/servo/servo/wiki/Implement-support-for-missing-XMLHttpRequest-APIs)
* [Add conformance tests to unicode-bidi and fix conformance bugs](https://github.com/servo/servo/wiki/Improve-specification-conformance-of-unicode-bidi-library)
* [Refactor GLES2 implementation for non-android platforms](https://github.com/servo/servo/issues/7484)

Needs refining:
* [Improve document focus support](https://github.com/servo/servo/wiki/Focus-student-project)
* [form validation](https://html.spec.whatwg.org/multipage/forms.html#constraint-validation)
* make image loading more conforming, implement basics of responsive images
