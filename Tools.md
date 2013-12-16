Useful tools and tricks for contributing to Servo:

### To search the source without leaving your browser

[Mozilla Cross-Reference (MXR)](http://mxr.mozilla.org/servo/) - source code index, updated daily. Add a [Firefox search keyword](https://support.mozilla.org/en-US/kb/how-search-from-address-bar) to use it more efficiently (for example, `sxr ScriptTask` for text search, `sxrf file_loader.rs` for filename).

### To create Tags table for Emacs
Assuming you are in the root directory of the Servo project,
``` bash
    RUST_SRC=./src/compiler/rust/src
    ctags-exuberant -e -f TAGS.emacs --languages=rust --options=$RUST_SRC/etc/ctags.rust -R src
```
will build the tags table in TAGS.emacs (takes around 3s)

You can then jump to the definition of any function or struct or enum by using `M-.` (`Alt + .`)

### More good stuff

See the [Emacs support page](https://github.com/mozilla/rust/wiki/Doc-Emacs-Support) on the Rust wiki