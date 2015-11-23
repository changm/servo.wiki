Servo's infrastructure is managed with SaltStack. Issues directly related to to the infrastructure's configuration should be filed on [the SaltFS repo](https://github.com/servo/saltfs). 

General infrastructure issues are filed under the [A-Infrastructure](https://github.com/servo/servo/issues?q=is%3Aopen+is%3Aissue+label%3AA-infrastructure) tag in the main Servo issue tracker.

Servo's DNS is managed by Mozilla IT. Use [this search](https://bugzilla.mozilla.org/buglist.cgi?v4=servo.org&o5=substring&f10=CP&f1=OP&o3=substring&v6=servo.org&o7=substring&short_desc=servo.org&f0=OP&f8=bug_file_loc&v3=servo.org&o2=substring&o6=substring&v7=servo.org&f9=CP&f4=alias&v5=servo.org&query_format=advanced&j1=OR&f3=component&f2=product&o4=substring&bug_status=UNCONFIRMED&bug_status=NEW&bug_status=ASSIGNED&bug_status=REOPENED&bug_status=RESOLVED&bug_status=VERIFIED&bug_status=CLOSED&short_desc_type=allwordssubstr&f5=short_desc&v8=servo.org&f6=status_whiteboard&v2=servo.org&f7=cf_crash_signature&o8=substring) to see how other tickets have been filed about it.

General information about the project's infrastructure goes in this wiki and should be linked from this list:

* [[Adding a repo to Homu]]
* [[Updating the Rust compiler used by Servo]]
* [[Buildbot administration]] - has list of IPs
* Servo's [[Highfive]]
* Servo's [[Crowbot]]
* [[Removing push notifications from IRC hooks]]