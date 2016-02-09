# Write automated tests for the WebDriver server

**Background information**: The [WebDriver](https://w3c.github.io/webdriver/webdriver-spec.html) specification defines a communication protocol for automating interactions with a web browser that would traditionally require a human being (eg. clicking the mouse on a particular link; typing text into an input field; etc.) This protocol is being implemented by major browsers such as [Firefox](https://developer.mozilla.org/en-US/docs/Mozilla/QA/Marionette/WebDriver), [Edge](https://msdn.microsoft.com/en-us/library/mt188085%28v=vs.85%29.aspx), and [Chrome](https://sites.google.com/a/chromium.org/chromedriver/home), and Servo also provides a [WebDriver server](https://github.com/servo/servo/blob/master/components/webdriver_server/lib.rs). The goal of this project is both to submit a broad range of automated client tests using the Python WebDriver API that can be run against multiple browsers, and also to report on how many of the tests Servo currently passes.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* run a simple webdriver script (eg. the python example from [earlier]) against Servo (`./mach run --webdriver 7000 tests/html/about-mozilla.html`)
* run the same script against another browser of your choice
* write an automated test for something straightforward (TODO fill in with more details when available)

**Subsequent steps**:
* TODO fill in with more details for suggested parts of the specification for which to write tests