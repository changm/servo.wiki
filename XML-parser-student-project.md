# Integrate an XML parser

* Make [RustyXML](https://github.com/Florob/RustyXML) a [dependency of the script crate](http://mxr.mozilla.org/servo/source/components/script/Cargo.toml)
* Create a Parser trait has a parse_chunk method
* Create an HTMLParser struct that contains the hubbub-related data in parse_html (such as the TreeHandler), and have it impl the Parser trait
* Create an XMLParser struct that contains the data necessary for using RustyXML and make it impl the Parser trait
* Rewrite parse_html to create the right Parser based on the HTTP Content-Type header (use `application/xhtml+xml` for the XML parser; see an [example](http://mxr.mozilla.org/servo/source/components/script/html/hubbub_html_parser.rs#579)
* Expand on the XML parser to use the events (`https://github.com/Florob/RustyXML/blob/master/src/xml/lib.rs#L135`) to perform the same actions as the HTML parser (see the callbacks in `TreeHandler`). Start with creating elements and setting attributes.
* Support executing scripts by checking the elements being added and using the same "discovery" mechanism the HTML parser does (see `js_script_listener`) 