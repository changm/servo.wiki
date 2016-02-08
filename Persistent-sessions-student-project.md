# Implement HTTP authorization UI and persistent sessions

**Background information**: Users routinely use web pages that support the notion of sessions. Logging into and using a web-based email reader relies on the web browser transmitting certain session data with every request to allow the web server to associate them with each other. Servo supports this today, but it doesn't support persisting this data when the web browser is closed and reopened. The intent of this project is to create the infrastructure to support this.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* TODO
  * cookies, localstorage, hsts, http authorization cache
  * implement http authorization UI using http://sourceforge.net/projects/tinyfiledialogs/files/?source=navbar  and https://www.httpwatch.com/httpgallery/authentication/

**Subsequent steps**:
* TODO