### Useful forward motion for DOM events
* dispatch missing common DOM events (`mousemove`, `mousedown`, `mouseup`, `click`) based on Servo events dispatched by the compositor task (see [send_mouse_event](http://mxr.mozilla.org/servo/source/src/components/main/compositing/compositor_layer.rs#232))
  * double click events?
  * https://github.com/mozilla/servo/pull/1866 adds centralized click dispatching and handling, but it's mostly orthogonal/rebaseable without much effort
  * once the above is merged, implementing `mouseenter`/`mouseleave` events and integrating [hover styling](http://mxr.mozilla.org/servo/source/src/components/script/script_task.rs#1042) (see `MouseOverQuery`) support would be a nice improvement
* touch events for android - probably a similar setup to the way we deal with mouse events in the compositor