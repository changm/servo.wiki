Contact: Manish Goregaokar (Manishearth, manishearth@gmail.com), Josh Matthews (jdm, josh@joshmatthews.net).

This project will be focused on implementing the bulk of the [File and Blob APIs](https://w3c.github.io/FileAPI/) in Servo, which are used for manipulating files and interacting with uploads. We currently support basic functionality on in-memory Blobs only.

## Project breakdown

This project may include:

* Filling in missing portions of the [File](https://w3c.github.io/FileAPI/#dfn-file), [Blob](https://w3c.github.io/FileAPI/#dfn-Blob), and [FileList](https://w3c.github.io/FileAPI/#dfn-filelist) APIs
* Making it possible for Blob to refer to data on disk
* The ability to create and manipulate [Blob URLs](https://w3c.github.io/FileAPI/#DefinitionOfScheme)
* Working file upload dialogs for at least one operating system (perhaps by binding into [nativefiledialog](https://github.com/mlabbe/nativefiledialog) or some existing UI toolkit library), and integration with form submission (`<input type="file">`)


Spec: https://w3c.github.io/FileAPI/

Reference:
* https://developer.mozilla.org/en-US/docs/Web/API/File
* https://developer.mozilla.org/en-US/docs/Web/API/Blob

Current implementation:
* https://github.com/servo/servo/blob/master/components/script/dom/webidls/Blob.webidl
* https://github.com/servo/servo/blob/master/components/script/dom/blob.rs
* https://github.com/servo/servo/blob/master/components/script/dom/webidls/File.webidl
* https://github.com/servo/servo/blob/master/components/script/dom/file.rs
* https://github.com/servo/servo/blob/master/components/script/dom/webidls/FileReader.webidl
* https://github.com/servo/servo/blob/master/components/script/dom/filereader.rs

## Suggestions for preparation

(Feel free to ask questions in #servo on [irc.mozilla.org](https://wiki.mozilla.org/IRC), or our [mailing list](https://www.mozilla.org/en-US/about/forums/#dev-servo)!)

* Read the existing File and Blob code; try to understand it and its relation to the spec; as well as how WebIDL works
* Read the code related to form submission and file handling (htmlformelement.rs, formdata.rs)
* Play around with https://github.com/mlabbe/nativefiledialog (perhaps try to [call it from Rust](https://doc.rust-lang.org/nightly/book/ffi.html)!)
* Gain experience using Rust by [solving an easy DOM issue](https://github.com/servo/servo/issues?q=is%3Aopen+label%3AA-content%2Fdom+label%3AE-easy). Please leave a comment saying that you're working on it.