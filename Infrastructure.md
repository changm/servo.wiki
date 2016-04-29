Servo's infrastructure is managed with SaltStack. Issues directly related to to the infrastructure's configuration should be filed on [the SaltFS repo](https://github.com/servo/saltfs). 

General infrastructure issues are filed under the [A-Infrastructure](https://github.com/servo/servo/issues?q=is%3Aopen+is%3Aissue+label%3AA-infrastructure) tag in the main Servo issue tracker.

Servo's DNS and SSL are managed through CloudFlare. Credentials for logging into CloudFlare are in the doc with all the other secrets. DNS entries are accessed by clicking the blue square labeled "DNS" in the row of blue squares near the top of the page.

General information about the project's infrastructure goes in this wiki and should be linked from this list:

* [[Adding a repo to Homu]]
* [Homu UI](http://build.servo.org/homu/)
* [[Updating the Rust compiler used by Servo]]
* [[Buildbot administration]] - has list of IPs
* [Buildbot UI](http://build.servo.org/)
* [[SaltStack Administration]]
* Servo's [[Highfive]]
* Servo's [[Crowbot]]
* [[Removing push notifications from IRC hooks]]