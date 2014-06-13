Thing | Status | Links/Notes
----|------|----
`Element.id` | Works | Spec: [link](http://dom.spec.whatwg.org/#dom-element-id)
`Element.className` | Works | Spec: [link](http://dom.spec.whatwg.org/#dom-element-classname)
`ParentNode.querySelector()` | Works  | Spec: [link](http://dom.spec.whatwg.org/#dom-parentnode-queryselector) Issue: [#851](https://github.com/mozilla/servo/issues/851) PR: [#2591](https://github.com/mozilla/servo/pull/2591) 
`ParentNode.querySelectorAll()` | Needs testing | Spec: [link](http://dom.spec.whatwg.org/#dom-parentnode-queryselectorall) Issue: [#851](https://github.com/mozilla/servo/issues/851) PR: [#2632](https://github.com/mozilla/servo/pull/2632)
`$.ajax` | Partially works  | GET works (everything doable with our current XHR implementation is doable with jQuery). POST is broken, but [#2631](https://github.com/mozilla/servo/pull/2631) should fix it