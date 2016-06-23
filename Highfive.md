https://github.com/highfive lives at https://github.com/servo/highfive and is hosted by Josh Matthews (jdm on GitHub/IRC) at [joshmatthews.net](http://www.joshmatthews.net/highfive/). 

The Highfive github account's credentials are stored in jdm's head. 

This is not to be confused with Rust's highfive, which is a fork that lives over at https://github.com/nrc/highfive and uses the account https://github.com/rust-highfive.

## Setting up Highfive on new repositories

Add a new webhook with the fields:

* Payload URL: http://www.joshmatthews.net/highfive/newpr.py
* content type: application/x-www-form-urlencoded
* Individual events
  * Issues
  * Pull Request
  * Issue comment
  * Status