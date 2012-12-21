So there's a lot to do. We'll try to outline the work here, with links to relevant bugs.

Some general goals for the near-term:

* _Demonstrate good performance at tasks that are hard for other engines._ Servo aims to have better responsiveness than existing engines in modern workloads. We need to identify these scenarios, create
test cases, and orient our work towards implementing them.
* _Implement the entire Servo architecture, including a multi-process front end_. Although true sandboxing is not a near term goal, we want to design Servo's interface for sandboxing and being multi-process from the start will make that easier.

Some things we do not need to focus on in the near term in order to achieve the above, though contributions in these areas would still be well-received:

* _HTML parsing in Rust_. We are using bindings to a credible HTML parser from the NetSurf. As a research platform it should get us a long way.
* _CSS parsing and selector matching in Rust_. As above, we are using NetSurf's.
* _Front end_. We don't need anything fancy for the UI, just a test bed.

## Near-term

### Architecture, infrastructure, cleanup
### Parsing
### DOM Bindings
### Layout
### Graphics
### Networking
### Sandbox
### Frontend
### Web API's
### Performance measurement

* Instrumentation

## Long-term

### HTML Parsing
### CSS Parsing and selector matching
### Web API's
