These projects are high-impact, and are designed to cover 1.5-2.5 months of work. They are often comprised of many smaller parts, so simply completing a subset of prioritized work would also be totally acceptable. This is a live document, so check back often.

* Make [Highfive](https://github.com/servo/highfive) installation and setup painless (<2 months)
  * extract all existing handlers into separate repositories
  * create a highfive github organization
  * make it straightforward to customize the list of installed handlers and support per-handler, per-instance configuration
  * write scripts and tutorials for setting up highfive with a github repository and free services like heroku
  * port parts of [rust-lang's](https://github.com/nrc/highfive) highfive to the new handler model
* Automated service like [Greenkeeper](https://greenkeeper.io) that files PRs that upgrade Cargo dependencies
  * post links to the commits include in the upgrade
  * probably needs to use [JSON data](http://paul.woolcock.us/posts/crates-io-license-survey.html) from crates.io
  * also consider automatically updating Servo's rustc and cargo (./rust-nightly-date and ./cargo-nightly-date)