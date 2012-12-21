So there's a lot to do. We'll try to outline the work here, with links to relevant bugs.

Some general goals for the near-term:

* _Demonstrate good performance at tasks that are hard for other engines._ Servo aims to have better responsiveness than existing engines in modern workloads. We need to identify these scenarios, create
test cases, and orient our work towards implementing them.
* _Implement the entire Servo architecture, including a multi-process front end_. Although true sandboxing is not a near term goal, we want to design Servo's interface for sandboxing, and being multi-process from the start will make that easier.

## Near-term

### Architecture, infrastructure, cleanup

DOM and display list type safety; refactoring; test suite; bots; navigation

### Content
* navigation

##### Parsing

* make sure all parsing is asynchronous. we should never (or rarely) be blocking on parsing

##### JavaScript
##### DOM bindings

### Layout

### Graphics
### Networking
### Sandbox
### Frontend
### Web API's
### Performance measurement
### Testing

* Instrumentation

## Long-term

### HTML
### CSS
### Web API's
### Codecs
### Networking
### Sandbox