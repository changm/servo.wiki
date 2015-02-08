# Implement WebDriver support

**Background information**: [WebDriver](https://code.google.com/p/selenium/wiki/GettingStarted) is a tool that's used for automatically testing web applications. It has also been adapted for automating web browsers while running tests. This project aims to create a server that will receive connections from WebDriver clients and execute commands to improve our test automation abilities.

**Initial step**: Build Servo, then make a new crate (aka library) that will be responsible for running a server and interacting with the protocol (see components/devtools_traits for an example of a minimal crate). Add a `run_server` function that takes a port number, and call it using the result of parsing a `--webdriver` command line argument from the code in `components/servo/lib.rs`. Use the code that starts a devtools server for reference (see `components/devtools/lib.rs` and `components/server/lib.rs`).

* Import the `[webdriver-rust](https://github.com/jgraham/webdriver-rust/)` library by modifying the appropriate `Cargo.toml` and start a server from the `run_server` function added previously. Use a stub implementation of the WebDriverHandler that only includes as much code as is necessary to make it compile.

```
<jgraham> jdm: NewSession, DeleteSession, Get, Execute[Async]Script, TakeScreenshot would be enough to get wptrunner working I would think```