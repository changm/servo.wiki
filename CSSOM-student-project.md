# Implement common parts of the CSSOM

**Background information**: One of many standards defined by the [CSS Working Group](http://dev.w3.org/csswg/) is the [CSS Object Model](http://dev.w3.org/csswg/cssom/). This provides a JS API that allows webpages to query and modify the CSS rules and properties that affect individual elements as well as whole pages. This project is intended to implement the most commonly-used portions of this specification to increase Servo's compatibility with existing webpages.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* create the [StyleSheet interface](https://drafts.csswg.org/cssom/#stylesheet). See [the documentation](http://doc.servo.org/servo/script/dom/index.html#adding-a-new-dom-interface) for how to go about this. The methods can all be stub implementations that do not return real data.
* create the [StyleSheetList interface](https://drafts.csswg.org/cssom/#stylesheetlist). Leave `[ArrayClass]` commented out, since it is not yet supported by Servo. Store a `JS<Document>` member to allow accessing a document's stylesheets.
* add the `styleSheets` attribute from the [Document extension](https://drafts.csswg.org/cssom/#extensions-to-the-document-interface) to `Document.webidl`, and make it return a new instance of `StyleSheetList` referencing the current document.
* run `./mach test-wpt /tests/wpt/html/dom/interfaces.html` and update the test result expectations according to [the documentation](https://github.com/servo/servo/blob/master/tests/wpt/README.md#updating-test-expectations)
* update `tests/wpt/mozilla/tests/mozilla/interfaces.html` to add the new interface names and allow the test to pass.

**Subsequent steps**:
TODO
* create the [CSSStyleSheet interface](https://drafts.csswg.org/cssom/#cssstylesheet)