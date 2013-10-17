_At the moment (2013/10/17), this page is not active. If you're interested in to add WebIDL bindings, you should read [this](https://github.com/mozilla/servo/wiki/Adding-a-new-WebIDL-binding)._

***

Find all webidl files at http://mxr.mozilla.org/mozilla-central/source/dom/webidl/.

When integrating them into Servo, comment out anything that causes a python error when generating bindings. Similarly, feel free to comment out anything that causes a nontrivial compile error when building the bindings (ie. more complicated than `HTMLFooElement doesn't implement a method named Bar`, where you can define the Bar method on the type).

https://github.com/jdm/servo/commit/04da4346e4ba8ffdb998e4fb530d76bfdfa2618e is a good reference for what's required for typical elements.

Elements styled _like this_ don't exist in Servo yet, so they need to be created and added to the HTML parser.

# Nonexistent Elements

# Completed Elements

- ~~HTMLAnchorElement~~ (jdm)
- ~~_HTMLAppletElement_~~ (june0cho)
- ~~_HTMLAreaElement_~~ (june0cho)
- ~~HTMLAsideElement~~ (saneyuki): -> `HTMLElement`
- ~~HTMLAudioElement~~ (saneyuki)
- ~~HTMLBRElement~~ (recrack)
- ~~_HTMLBaseElement_~~ (june0cho)
- ~~HTMLBodyElement~~ (june0cho)
- ~~HTMLBoldElement~~ : -> `HTMLElement`
- ~~_HTMLButtonElement_~~ (jdm)
- ~~_HTMLCanvasElement_~~ (saneyuki)
- ~~_HTMLDataElement_~~ (june0cho)
- ~~_HTMLDataListElement_~~ (jdm)
- ~~_HTMLDirectoryElement_~~ (jdm)
- ~~HTMLDivElement~~ (jdm)
- ~~HTMLDListElement~~ (jack)
- ~~_HTMLEmbedElement_~~ (jdm)
- ~~_HTMLFieldSetElement_~~ (jdm)
- ~~HTMLFontElement~~ (jdm)
- ~~HTMLFormElement~~ (sonwow)
- ~~_HTMLFrameElement_~~ (jdm)
- ~~_HTMLFrameSetElement_~~ (jdm)
- ~~HTMLHRElement~~ (saneyuki)
- ~~HTMLHeadElement~~ (jdm)
- ~~HTMLHeadingElement~~ (jdm)
- ~~HTMLHtmlElement~~ (jdm)
- ~~HTMLIframeElement~~ (jdm)
- ~~HTMLImageElement~~ (jdm)
- ~~HTMLInputElement~~ (saneyuki)
- ~~HTMLItalicElement~~ (saneyuki): -> `HTMLElement`
- ~~HTMLLabelElement~~ (saneyuki)
- ~~HTMLLegendElement~~ (saneyuki)
- ~~HTMLLinkElement~~ (recrack)
- ~~HTMLLIElement~~ (saneyuki): <- `HTMLListItemElement`
- ~~_HTMLMapElement_~~ (jdm)
- ~~HTMLMediaElement~~ (saneyuki)
- ~~HTMLMetaElement~~ (saneyuki)
- ~~_HTMLMeterElement_~~ (jdm)
- ~~_HTMLModElement_~~ (jdm)
- ~~_HTMLObjectElement_~~ (jdm)
- ~~HTMLOListElement~~ (smellman)
- ~~_HTMLOptGroupElement_~~ (jdm)
- ~~HTMLOptionElement~~ (jdm)
- ~~_HTMLOutputElement_~~ (jdm)
- ~~HTMLParagraphElement~~ (saneyuki)
- ~~_HTMLParamElement_~~ (jdm)
- ~~HTMLPreElement~~ (saneyuki)
- ~~HTMLProgressElement~~ (saneyuki)
- ~~_HTMLQuoteElement_~~ (saneyuki)
- ~~HTMLScriptElement~~ (saneyuki)
- ~~HTMLSectionElement~~ (saneyuki): -> `HTMLElement`
- ~~HTMLSelectElement~~ (jdm)
- ~~_HTMLSourceElement_~~ (sonwow)
- ~~HTMLSmallElement~~ (ysuzuki)
- ~~HTMLSpanElement~~ (saneyuki)
- ~~HTMLStyleElement~~ (saneyuki)
- ~~_HTMLTableCaptionElement_~~ (sonwow)
- ~~HTMLTableCellElement~~ (saneyuki)
- ~~_HTMLTableColElement_~~ (saneyuki)
- ~~HTMLTableElement~~ (saneyuki)
- ~~HTMLTableRowElement~~ (saneyuki)
- ~~_HTMLTableSelectionElement_~~ (saneyuki): This is converted from `HTMLTableBodyElement`.
- ~~HTMLTemplateElement~~ (saneyuki)
- ~~HTMLTextAreaElement~~ (saneyuki)
- ~~_HTMLTimeElement_~~ (sonwow)
- ~~HTMLTitleElement~~ (ysuzuki)
- ~~HTMLTrackElement~~ (saneyuki)
- ~~HTMLUListElement~~ (sonwow)
- ~~HTMLVideoElement~~ (saneyuki)
- ~~UnknownElement~~ (jdm)

# Other nodes
- ~~Text~~ (jdm)
- ~~Comment~~ (jdm)
- ~~Doctype~~ (jdm)