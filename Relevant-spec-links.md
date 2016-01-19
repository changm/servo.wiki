**Note:** The spec list at https://platform.html5.org/ attempts to provide links to all relevant specs using the guidelines documented on this page; cases where it currently doesn’t merit a [pull request](https://github.com/whatwg/platform.html5.org/pulls) or [issue report](https://github.com/whatwg/platform.html5.org/issues).

# Source

* Prefer WHATWG specifications over W3C ones

## WHATWG

* Use HTTPS

## W3C

* Always use the Editor's Draft
* Use HTTPS

# Multipages

If you're linking to 'multipage', don't include the page in the URL since the page is not stable. e.g.:

* WHATWG
 * `https://html.spec.whatwg.org/multipage/#root-element` instead of
 * `https://html.spec.whatwg.org/multipage/infrastructure.html#root-element`
* W3C
 * `https://www.w3.org/html/wg/drafts/html/master/#introduction-16` instead of
 * `https://www.w3.org/html/wg/drafts/html/master/rendering.html#introduction-16`

# Spec links

* HTML living standard: https://html.spec.whatwg.org/multipage/
* DOM living standard: https://dom.spec.whatwg.org/
* UI Events (formerly DOM Level 3 Events): https://w3c.github.io/uievents/
* Quirks mode: https://quirks.spec.whatwg.org/
* URL: https://url.spec.whatwg.org/
* XHR: https://xhr.spec.whatwg.org/
* Encoding: https://encoding.spec.whatwg.org/
* MIME sniffing: https://mimesniff.spec.whatwg.org/
* CSS editor’s drafts: https://drafts.csswg.org/
  * Status of each spec: https://www.w3.org/Style/CSS/current-work
  * CSSOM: https://drafts.csswg.org/cssom/
  * CSS 2: https://drafts.csswg.org/css2/
* [WebComponents](https://w3c.github.io/webcomponents/explainer/)
  * Shadow DOM: https://w3c.github.io/webcomponents/spec/shadow/
  * HTML Templates: https://html.spec.whatwg.org/multipage/#the-template-element
  * HTML Imports: https://w3c.github.io/webcomponents/spec/imports/
  * Custom Elements: https://w3c.github.io/webcomponents/spec/custom/
* SVG: https://svgwg.org/svg2-draft/

# CSS 2

CSS 2 is a special snowflake. Some, but not all, of its chapters are superseded by newer Level 3+ documents. Look at CSS 2 for the feature-set to prioritize, but at the new specs (which are often more detailed and precise) for implementation. Consider the stability of the spec before implementing new features.

* [Section 1.4.2.1. CSS property definitions, Value](https://drafts.csswg.org/css2/about.html#value-defs) → [CSS Values and Units, Chapter 2. Value Definition Syntax](https://drafts.csswg.org/css-values/#value-defs)
* [Chapter 4. Syntax and basic data types](https://drafts.csswg.org/css2/syndata.html) → [CSS Syntax](https://drafts.csswg.org/css-syntax/) and [CSS Values and Units](https://drafts.csswg.org/css-values/)
* [Chapter 5. Selectors](https://drafts.csswg.org/css2/selector.html) → [Selectors](https://drafts.csswg.org/selectors4/) and [Selectors Level 3, Chapter 7. Pseudo-elements](https://drafts.csswg.org/selectors3/#pseudo-elements)
* [Chapter 6. Assigning property values, Cascading, and Inheritance](https://drafts.csswg.org/css2/cascade.html) → [CSS Cascade](https://drafts.csswg.org/css-cascade/)
* [Chapter 7. Media types](https://drafts.csswg.org/css2/media.html) → [Media Queries](https://drafts.csswg.org/mediaqueries/) and [CSS Conditional Rules](https://drafts.csswg.org/css-conditional/)
* [Chapter 10. Visual formatting model details](https://drafts.csswg.org/css2/visudet.html)
  * *Preferred (minimum) width*, *shrink-to-fit* → [CSS Intrinsic & Extrinsic Sizing](https://drafts.csswg.org/css-sizing/)
* [Chapter 11. Visual effects](https://drafts.csswg.org/css2/visufx.html)
  * [Section 11.1.1. Overflow: the 'overflow' property](https://drafts.csswg.org/css2/visufx.html#overflow) → [CSS Overflow](https://drafts.csswg.org/css-overflow/)
  * [Section 11.1.2. Clipping: the 'clip' property](https://drafts.csswg.org/css2/visufx.html#clipping) → [CSS Masking, Appendix A. The deprecated clip property](http://dev.w3.org/fxtf/css-masking-1/#clip-property)
* [Chapter 12. Generated content, automatic numbering, and lists](https://drafts.csswg.org/css2/generate.html)
  * 12.4 *Automatic counters and numbering* and 12.5. *Lists* → [CSS Lists and Counters](https://drafts.csswg.org/css-lists/) (but don’t use [Section 7. Positioning Markers](https://drafts.csswg.org/css-lists/#positioning-markers) yet)
  * Values of `list-style-type` → [CSS Counter Styles](https://drafts.csswg.org/css-counter-styles/)
* [Chapter 13. Paged Media](https://drafts.csswg.org/css2/page.html) → [CSS Paged Media](https://drafts.csswg.org/css-page/) and [CSS Fragmentation](https://drafts.csswg.org/css-break/)
* [Chapter 14. Colors and Backgrounds](https://drafts.csswg.org/css2/colors.html) → [CSS Color](https://drafts.csswg.org/css-color/) and [CSS Backgrounds and Borders](https://drafts.csswg.org/css-backgrounds/)
* [Chapter 15. Fonts](https://drafts.csswg.org/css2/fonts.html) → [CSS Fonts](https://drafts.csswg.org/css-fonts/)
* [Chapter 16. Text](https://drafts.csswg.org/css2/text.html) → [CSS Text](https://drafts.csswg.org/css-text/) and [CSS Text Decoration](https://drafts.csswg.org/css-text-decor/)
* [Chapter 18. User interface](https://drafts.csswg.org/css2/ui.html)
  * [Section 18.1. Cursors: the 'cursor' property](https://drafts.csswg.org/css2/ui.html#cursor-props) → [CSS Basic User Interface, Section 7.1. Pointer interaction](https://drafts.csswg.org/css-ui/#pointer-interaction)
  * [Section 18.2. System Colors](https://drafts.csswg.org/css2/ui.html#system-colors) → [CSS Color, Appendix A. Deprecated CSS System Colors](https://drafts.csswg.org/css-color/#system-colors)
  * [Section 18.3. User preferences for fonts](https://drafts.csswg.org/css2/ui.html#system-fonts) → [CSS Fonts](https://drafts.csswg.org/css-fonts/)
  * [Section 18.4. Dynamic outlines: the 'outline' property](https://drafts.csswg.org/css2/ui.html#dynamic-outlines) → [CSS Basic User Interface, Chapter 5. Outline properties](https://drafts.csswg.org/css-ui/#outline-props)
* [Appendix A. Aural style sheets](https://drafts.csswg.org/css2/aural.html) → [CSS Speech](https://drafts.csswg.org/css-speech/)
* [Appendix D. Default style sheet for HTML 4](https://drafts.csswg.org/css2/sample.html) → [HTML, Chapter 14. Rendering](https://www.whatwg.org/specs/web-apps/current-work/multipage/rendering.html)