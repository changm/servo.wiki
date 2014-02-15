* HTML living standard: http://www.whatwg.org/specs/web-apps/current-work/multipage/
* DOM living standard: http://dom.spec.whatwg.org/
* DOM Level 3 Events: https://dvcs.w3.org/hg/dom3events/raw-file/tip/html/DOM3-Events.html
* CSSOM editor's draft: http://dev.w3.org/csswg/cssom/
* CSS2: http://www.w3.org/TR/CSS2/
  
  Some chapters are superseded by newer specs. Look at CSS2 for the feature-set to prioritize, but at the new specs (which are often more detailed and precise) for implementation.
  * [Chapter 4. Syntax and basic data types](http://www.w3.org/TR/CSS2/syndata.html) → [CSS Syntax](http://dev.w3.org/csswg/css-syntax/) and [CSS Values and Units](http://dev.w3.org/csswg/css-values/)
  * [Chapter 5. Selectors](http://www.w3.org/TR/CSS2/selector.html) → [Selectors](http://dev.w3.org/csswg/selectors4/)
  * [Chapter 6. Assigning property values, Cascading, and Inheritance](http://www.w3.org/TR/CSS2/cascade.html) → [CSS Cascade](http://dev.w3.org/csswg/css-cascade/)
  * [Chapter 7. Media types](http://www.w3.org/TR/CSS2/media.html) → [Media Queries](http://dev.w3.org/csswg/mediaqueries/) and [CSS Conditional Rules](http://dev.w3.org/csswg/css-conditional/)
  * Part of [Chapter 12. Generated content, automatic numbering, and lists](http://www.w3.org/TR/CSS2/generate.html) → [CSS Counter Styles](http://dev.w3.org/csswg/css-counter-styles/)
  * [Chapter 14. Colors and Backgrounds](http://www.w3.org/TR/CSS2/colors.html) → [CSS Color](http://dev.w3.org/csswg/css-color/) and [CSS Backgrounds and Borders](http://dev.w3.org/csswg/css-backgrounds/)
  * [Chapter 15. Fonts](http://www.w3.org/TR/CSS2/fonts.html) → [CSS Fonts](http://dev.w3.org/csswg/css-fonts/)
  * [Chapter 16. Text](http://www.w3.org/TR/CSS2/text.html) → [CSS Text](http://dev.w3.org/csswg/css-text/)
  * [Appendix A. Aural style sheets](http://www.w3.org/TR/CSS2/aural.html) → [CSS Speech](http://dev.w3.org/csswg/css-speech/)
  * [Appendix D. Default style sheet for HTML 4](http://www.w3.org/TR/CSS2/sample.html) → [HTML, Chapter 14. Rendering](http://www.whatwg.org/specs/web-apps/current-work/multipage/rendering.html)
* CSS editor’s drafts: http://dev.w3.org/csswg/
  * Status of each spec: http://www.w3.org/Style/CSS/current-work
* Quirks mode: http://quirks.spec.whatwg.org/

```
[12:10:08] <Ms2ger> If it's on http://spec.whatwg.org/, use that
[12:10:26] <Ms2ger> Otherwise, if it's on {dev,dvcs}.w3.org, use that
[12:10:56] <Ms2ger> Otherwise, if it's CSS2.1, use http://www.w3.org/TR/CSS21/
[12:11:00] <Ms2ger> Otherwise... What?
```
```
[13:45:39] <jgraham> the general rules are a) prefer WHATWG specs over W3C ones, always and b) if you have to use W3C specs always use editor's drafts
```