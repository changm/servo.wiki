# Implement HTML5 form validation

**Background information**: The HTML5 specification defines a [mechanism](https://html.spec.whatwg.org/multipage/forms.html#the-constraint-validation-api) by which website authors can require browsers to validate the contents of forms before the user is allowed to submit them. Servo currently implements support for a subset of the form element types defined by the specification; this project is intended to implement the client-side validations steps and extend the supported subset to include additional form elements that support validation.

**Initial steps**:
* compile Servo and ensure that it runs on `tests/html/about-mozilla.html`
* email the [mozilla.dev.servo](https://www.mozilla.org/en-US/about/forums/#dev-servo) mailing list introducing your group and your progress
* uncomment the attributes in `ValidityState.webidl` and fix the resulting build errors by implementing appropriate stub methods in `validitystate.rs`
* make the `ValidityState` constructor take an `&Element` argument and store it as a `JS<Element>` member in `ValidityState`
* add a new enum that represents each possible validity check in `ValidityState`
* define a `Validatable` trait that contains a method which accepts this enum as an argument (see the `Activatable` trait for inspiration)
* implement this trait for the form element types (`HTMLInputElement`, `HTMLSelectElement`, `HTMLButtonElement`, etc.), and define an `as_maybe_validatable` method on `Element` which returns an `&Validatable` value if the element implements the trait (see `as_maybe_activatable` for inspiration)
* Use the newly-added `JS<Element>` member to call these new methods as appropriate in each of the stub methods in `ValidityState`

**Subsequent steps**:
* Add a method to `HTMLFormElement` that implements the steps to [statically validate the constraints of a form element](https://html.spec.whatwg.org/multipage/forms.html#statically-validate-the-constraints)
* Add a method to `HTMLFormElement` that implements the steps to [interactively validate the constraints of a form element](https://html.spec.whatwg.org/multipage/forms.html#interactively-validate-the-constraints) 
* Implement the `[checkValidity](https://html.spec.whatwg.org/multipage/forms.html#the-form-element:statically-validate-the-constraints)` API for `HTMLFormElement`
* Implement the `[reportValidity](https://html.spec.whatwg.org/multipage/forms.html#the-form-element:interactively-validate-the-constraints) API for `HTMLFormElement`
* Implement each [validity state](https://html.spec.whatwg.org/multipage/forms.html#validity-states) defined in the spec as applicable. This can include implementing support for attributes such as `min`, `max`, `minlength`, etc.
* Modify the implementation of the `[form submission algorithm](https://html.spec.whatwg.org/multipage/forms.html#form-submission-algorithm:interactively-validate-the-constraints)` to include constraint validation