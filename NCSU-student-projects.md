All of these projects will require reading and writing [Rust](http://rust-lang.org/) code; see the language [guide](https://doc.rust-lang.org/nightly/book/) for an introduction. It will also often be useful to be able to read and write simple HTML/JS for understanding existing automated tests and writing your own. More documentation about Rust can be found at the [documentation hub](https://doc.rust-lang.org/nightly/index.html), and live technical support is available on [IRC](https://wiki.mozilla.org/IRC) in the #rust and #rust-beginners channels. Servo has its own [documentation](http://doc.servo.org/), too.

For any project, if you are encountering general language-related problems (e.g. compiler errors that don't make sense), consider asking for help in #rust/#rust-beginners, or in [r/rust](http://www.reddit.com/r/rust) on Reddit, or the friendly [users.rust-lang.org](http://users.rust-lang.org/) discussion forum.

For Servo-specific questions (where code is located; system architecture; questions about the projects; etc.) the [#servo IRC channel](https://wiki.mozilla.org/IRC) and the [dev-servo mailing list](https://www.mozilla.org/en-US/about/forums/#dev-servo) are excellent places to seek more help. Ensure that you have [subscribed](https://lists.mozilla.org/listinfo/dev-servo) to the mailing list before attempting to send messages to it, or they may be caught by the spam filter. Please read our guide to [contributing](https://github.com/servo/servo/blob/master/CONTRIBUTING.md) for best practices in using Git and making pull requests to the project.

* [Implement form element validation](https://github.com/servo/servo/wiki/Form-validation-student-project)
* [Make image loads conform with the spec](https://github.com/servo/servo/wiki/Image-load-conformance-student-project)
* common parts of DOM API for [CSSOM](http://dev.w3.org/csswg/cssom/)
  * StyleSheet, CSSStyleSheet, CSSRuleList, CSSRule, CSSStyleRule, MediaList, Document.styleSheets
* write [webdriver](https://w3c.github.io/webdriver/webdriver-spec.html) client tests according to specification (see [related issue](https://github.com/servo/servo/issues/5970)) (requires Python instead of Rust)
* write devtools client test harness and tests for devtools server
* Implement persistent session support
  * cookies, localstorage, hsts, http authorization cache
  * implement http authorization UI using http://sourceforge.net/projects/tinyfiledialogs/files/?source=navbar  and https://www.httpwatch.com/httpgallery/authentication/