# Implement private browsing

**Background information**: All major web browsers support a mode where persistent data such as cookies, logins, history, and downloads are forgotten after the session ends. Additionally, this mode is allowed to run concurrently with the regular, persistent session, without the data from either one interfering with the other. Servo is currently designed around global, shared storage for these sorts of features and therefore lacks this mode. The goal of this project is to implement support for this session partitioning feature.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* TODO

**Subsequent steps**:
* TODO