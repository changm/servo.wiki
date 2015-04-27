# Source

* Prefer WHATWG specifications over W3C ones

## WHATWG

* Use HTTPS

## W3C

* Always use the Editor's Draft

# Multipages

If you're linking to 'multipage', don't include the page in the URL since the page is not stable. e.g.:

* WHATWG
 * `https://html.spec.whatwg.org/multipage/#root-element` instead of
 * `https://html.spec.whatwg.org/multipage/infrastructure.html#root-element`
* W3C
 * `http://www.w3.org/html/wg/drafts/html/master/#introduction-16` instead of
 * `http://www.w3.org/html/wg/drafts/html/master/rendering.html#introduction-16`

# Spec links

* HTML living standard: https://html.spec.whatwg.org/multipage/
* DOM living standard: https://dom.spec.whatwg.org/
* DOM Level 3 Events: https://dvcs.w3.org/hg/dom3events/raw-file/tip/html/DOM3-Events.html
* Quirks mode: https://quirks.spec.whatwg.org/
* URL: https://url.spec.whatwg.org/
* Encoding: https://encoding.spec.whatwg.org/
* MIME sniffing: https://mimesniff.spec.whatwg.org/
* CSS editor’s drafts: http://dev.w3.org/csswg/
  * Status of each spec: http://www.w3.org/Style/CSS/current-work
  * CSSOM: http://dev.w3.org/csswg/cssom/
  * CSS 2: http://dev.w3.org/csswg/css2/
* [WebComponents](https://w3c.github.io/webcomponents/explainer/)
  * Shadow DOM: https://w3c.github.io/webcomponents/spec/shadow/
  * HTML Templates: https://html.spec.whatwg.org/multipage/#the-template-element
  * HTML Imports: https://w3c.github.io/webcomponents/spec/imports/
  * Custom Elements: https://w3c.github.io/webcomponents/spec/custom/
* SVG: https://svgwg.org/svg2-draft/

# CSS 2

CSS 2 is a special snowflake. Some, but not all, of its chapters are superseded by newer Level 3+ documents. Look at CSS 2 for the feature-set to prioritize, but at the new specs (which are often more detailed and precise) for implementation. Consider the stability of the spec before implementing new features.

* [Section 1.4.2.1. CSS property definitions, Value](http://dev.w3.org/csswg/css2/about.html#value-defs) → [CSS Values and Units, Chapter 2. Value Definition Syntax](http://dev.w3.org/csswg/css-values/#value-defs)
* [Chapter 4. Syntax and basic data types](http://dev.w3.org/csswg/css2/syndata.html) → [CSS Syntax](http://dev.w3.org/csswg/css-syntax/) and [CSS Values and Units](http://dev.w3.org/csswg/css-values/)
* [Chapter 5. Selectors](http://dev.w3.org/csswg/css2/selector.html) → [Selectors](http://dev.w3.org/csswg/selectors4/) and [Selectors Level 3, Chapter 7. Pseudo-elements](http://dev.w3.org/csswg/selectors3/#pseudo-elements)
* [Chapter 6. Assigning property values, Cascading, and Inheritance](http://dev.w3.org/csswg/css2/cascade.html) → [CSS Cascade](http://dev.w3.org/csswg/css-cascade/)
* [Chapter 7. Media types](http://dev.w3.org/csswg/css2/media.html) → [Media Queries](http://dev.w3.org/csswg/mediaqueries/) and [CSS Conditional Rules](http://dev.w3.org/csswg/css-conditional/)
* [Chapter 10. Visual formatting model details](http://dev.w3.org/csswg/css2/visudet.html)
  * *Preferred (minimum) width*, *shrink-to-fit* → [CSS Intrinsic & Extrinsic Sizing](http://dev.w3.org/csswg/css-sizing/)
  * Sizing of replaced elements → [CSS Image Values and Replaced Content, Chapter 5. Sizing Images and Objects in CSS](http://dev.w3.org/csswg/css-images-3/#sizing)
* [Chapter 11. Visual effects](http://dev.w3.org/csswg/css2/visufx.html)
  * [Section 11.1.1. Overflow: the 'overflow' property](http://dev.w3.org/csswg/css2/visufx.html#overflow) → [CSS Overflow](http://dev.w3.org/csswg/css-overflow/)
  * [Section 11.1.2. Clipping: the 'clip' property](http://dev.w3.org/csswg/css2/visufx.html#clipping) → [CSS Masking, Appendix A. The deprecated clip property](http://dev.w3.org/fxtf/css-masking-1/#clip-property)
* [Chapter 12. Generated content, automatic numbering, and lists](http://dev.w3.org/csswg/css2/generate.html)
  * 12.4 *Automatic counters and numbering* and 12.5. *Lists* → [CSS Lists and Counters](http://dev.w3.org/csswg/css-lists/)
  * Values of `list-style-type` → [CSS Counter Styles](http://dev.w3.org/csswg/css-counter-styles/)
* [Chapter 13. Paged Media](http://dev.w3.org/csswg/css2/page.html) → [CSS Paged Media](http://dev.w3.org/csswg/css-page/) and [CSS Fragmentation](http://dev.w3.org/csswg/css-break/)
* [Chapter 14. Colors and Backgrounds](http://dev.w3.org/csswg/css2/colors.html) → [CSS Color](http://dev.w3.org/csswg/css-color/) and [CSS Backgrounds and Borders](http://dev.w3.org/csswg/css-backgrounds/)
* [Chapter 15. Fonts](http://dev.w3.org/csswg/css2/fonts.html) → [CSS Fonts](http://dev.w3.org/csswg/css-fonts/)
* [Chapter 16. Text](http://dev.w3.org/csswg/css2/text.html) → [CSS Text](http://dev.w3.org/csswg/css-text/) and [CSS Text Decoration](http://dev.w3.org/csswg/css-text-decor/)
* [Chapter 18. User interface](http://dev.w3.org/csswg/css2/ui.html)
  * [Section 18.1. Cursors: the 'cursor' property](http://dev.w3.org/csswg/css2/ui.html#cursor-props) → [CSS Basic User Interface, Section 7.1. Pointer interaction](http://dev.w3.org/csswg/css-ui/#pointer-interaction)
  * [Section 18.2. System Colors](http://dev.w3.org/csswg/css2/ui.html#system-colors) → [CSS Color, Appendix A. Deprecated CSS System Colors](http://dev.w3.org/csswg/css-color/#system-colors)
  * [Section 18.3. User preferences for fonts](http://dev.w3.org/csswg/css2/ui.html#system-fonts) → [CSS Fonts](http://dev.w3.org/csswg/css-fonts/)
  * [Section 18.4. Dynamic outlines: the 'outline' property](http://dev.w3.org/csswg/css2/ui.html#dynamic-outlines) → [CSS Basic User Interface, Chapter 5. Outline properties](http://dev.w3.org/csswg/css-ui/#outline-props)
* [Appendix A. Aural style sheets](http://dev.w3.org/csswg/css2/aural.html) → [CSS Speech](http://dev.w3.org/csswg/css-speech/)
* [Appendix D. Default style sheet for HTML 4](http://dev.w3.org/csswg/css2/sample.html) → [HTML, Chapter 14. Rendering](http://www.whatwg.org/specs/web-apps/current-work/multipage/rendering.html)
