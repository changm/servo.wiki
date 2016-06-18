# An Overview of Servo's Layout Pipeline as of Summer 2016

This page is intended to, along with comments in the code, serve as a guide to the current incarnation of Servo's layout algorithm. In particular, the focus is on the sequence of steps to produce a display list from a DOM.

# Servo's style system

It's in the components/style directory. Two other pieces are the cssparser and the syntax piece.
It knows about @-rules and qualified rules. The definition of every property is not in the css parser or the syntax module.
The definition of properties are in the servo style crates.

The part that's interesting to people is how to add a new property. For that, there's a property subdir in the style crate.
There is a lot of generated code here because there is code that wants to do things for every property.
This code predates the compilers plugin system, and macros are not strong enough.
So instead there is a python library that has a mako file that generates Rust code.
In the process, it generate code from the properties.

There are two directories; longhands and shorthands.
Inside longhands, there is one file per style struct. Properties are divided per style struct, as in Gecko, to save memory.
If you look at the background-color definition, you can see that there are blocks for each value.
Each value expands to a rust module per property.
There will be one Rust type per property (though they can be same for ones that are similar).
There is one for the specified value, which is what is parsed from the spreadsheet.
There is also one of the computed value.
There is a submodule for the computed value, called `T`. There can be more things here sometimes,
but that is what is used from layout.
In the `ToCss` trait there is a definition of how to serialize the values.
There is also an initial_value function that defines how to initialize things.

Most interesting is the function to `parse` the values.
The idea of the CSS parser is that you get a struct of type `cssparser::Parser`.
There is a `next` method that defines a `Result`. If you are at the end of the input you get Nothing.
Otherwise, there is an enum with the `Token`.
The cssparser crate takes care of escaping inside of CSS.
The idea is that cssparsing is centered around the `Result` type. That has values `Ok` or an `Err`.
Typically, you will have a bunch of functions that have a `Result` of something. We use functions that 
return these so that we can use the `try` function.
So, you call `input.try` to see if you get the expected value, and then fail otherwise.

If you are adding a new property, you will write a new block of code in this macro file and based on the specification you will parse things per the spec. e.g., `background-image` supports comma-separated `bg-image`. So you would go to the `parse` 
method for the `background-image` property. You get input, which is a parser. So you will call `try`, giving it a closure and then
call `expect_ident_matching` if needed. Otherwise, you can just call `next` and check the value, but the `expect_*` cases handle checking for common cases. In this case, we want the identifier `"none"`, and the `expect_ident_matching` thing works.
If that fails, then the try method takes care of rewinding the parser to the position it was at in the start. So, you can check for a variant and try the other ones.
If the parse failed, then we attempt to wrap up the input into an Image enum and then return it.

`try` can handle restoration of position even if there were more than one item.

Q: does it emit tokens?
A: Emits computed values.

The tokens list also contains blocks, e.g., `ParenthesisBlock`. It is nullary (has no arguments). So, if you have one of those you call a special method, `parse_nested_block`. After you get one, you call that.
So, if you get a paren block, you might be looking at `linear-gradient`, call `parse_nested_block`, and then you can parse the function inside it.
If you have nested parenthesis or blocks, the cssparser will handle the matching of them.
`parse_nested_block` will ensure that you have parsed it all.
For example, you might have more stuff after the close parenthesis until the end of the block. It will ensure that you consume it all.
This validation is also present for things that are not nested blocks, e.g., that normal properties declaration do not have extra gunk at the end.
This is done by the function `parse_entirely`. It is only used in the code that parses blocks of property declarations.

There are many other convenience methods in the parser type, but those are the important ones.

The other thing that we have to write for every property is how to convert a specified value to a computed value.
Done in a trait. The common patterns have been implemented as a function. You can also fall back to python where needed to generate code.
When the property value is only one of a few keywords, there is a `helper.single_keyword` python-level function that defines them all automatically.
There is one that has `gecko`-only code.
`product = "gecko"` in this file means that it is supported only for stylo.
These are just python strings, so you can have python code to do conditional things.

Q: python mako stuff forever
We'd like to move it to something that more cleanly separates the definition of the property from the code generation.
Possibly from the Rust compiler's libsyntax would be great.
However, what we have for now works and is very flexible.
Also, Rust's libsyntax is not stable (or on the stability path) and would require that the style system is on nightly Rust instead of stable.

The helpers like `single_keyword` are defined in the properties directory in helpers.mako.rs.
There are some python loops over the keywords in this code, but you should generally not need to look at it.
In the cases where the specified value is the same as the computed value, there is a marker trait `ComputedValueAsSpecified` that lets you skip implementing `to_computed_value`.

In the CSS cascade spec, there are different stages of value. They are not all represented directly during value processing.
The idea of computed values is that they are the value for one element. So length can have an `em` unit, which is based on the font size.
The computed value CANNOT depend on layout. If you have `auto`, it will remain the computed value .
Those are called used values. Those are not represented explicitly.
In the case of `width`, on flows in the layout code in servo, we have a rectangle that corresponds to the size of the flow, and that is where the used value for the `width` is. So the used value is `max_width` and `width` is the computed value.

In some cases the used value will depend on layout. So the computed values can contain a percentage. But, in other cases, e.g., line-height, they can refer to the font size, in which case they can be expanded.

The intended definition of computed values is to be computed without performing layout.
Computed values stay within the CSS system. Used values need the layout system.
There are some places where getComputedValue may return one or another from script, but that
should not be read as related to computed vs. used values in styles.

How about display when it depends on {?}?
In properties.mako.rs, we have the cascade, which is where we deal with that.
In `cascade`, there is stuff for every declaration. We create a computed `Context`, which is what's given to the computed
values method. In that context, we have things like the whether something `is_root_element`, the `viewport_size`,
the `initial_style`, and the actual `style` that is currently being computed.
The `early` properties are the ones you need first because the `other` ones depend on them. There are only two phases.
`font-size` is one of the early ones.
In gecko, there is a thing that resolves the dependencies at compile-time and generates code that handles these
dependencies.
Ours is closer to the WebKit design.
There are not many dependencies other than `em`, but some of the `alignment` ones depend on properties on the parents.
We have some limitations in the style crate where the initial values are represented in the computed values, since they are often
used as inherited values. 
In that case, using the computed value works well. In some cases, e.g., `border-*-width`, the initial value is `medium`, but the computed value step says that if the style is not `medium`, then the width should be 0. So we have an initial value, but we need to change it at the end of the function if it's still there.
In that case, we have a fixup function.

Ideally, the computed value type would have more information about whether they were initial or not. Possibly, we should do initial values as specified types...
It's possibly better to stick with Auto, but then it might leak into other modules and possibly lead to dangerous wildcard patterns.

Unfortunately, dependencies are all called out in prose in the spec, not in the actual blocks defining the properties.
So, it's hard to build things that auto-check or mechanize things.
That said, it should all be in the spec so that the PR author or reviewer can notice.

Q: do we traverse the tree twice for early vs other properties?
No, for a given element, go over all properties that apply early. Then a second time for the other ones.

# Stylo

For stylo, when you define a property using those blocks, one of the parameters is products. The default is both.
But, you can define it as `product="servo"` or `product="gecko"`. 
That's all that's needed to define properties for just one or the other engine.
There are some cases where the property is in both with different sets of values.
That is where in the definition there is python code that does `if product == "gecko"`.
Finally, there is a `gecko_ffi_name`, which calls out where the gecko style structs have a different member name than the Servo ones.
There's also some code that will capitalize things, add `m`s, and add underscores, and that typically works.
But when the property is `float`, we would generate `mFloat` but it should be called `mFloats` in Gecko.
In that case, name of the rust identifier in Servo is generated from the CSS name and does not match the Gecko internal name.

For stylo, there is a different toplevel crate.
In the servo repository, it is in ports/geckolib. It also has some mako templates for some FFI things in stylo.
That loads in the default templates and adds on to them.

# Flow tree

Style calculation was the first pass over the DOM tree. The result of that is getting the compute values for each DOM node.
The next pass is flow tree construction. It plays a similar role to the frame tree in gecko.
It's bottom-up. We do a top-down traversal to assign styles
Then bottom-up to build the flow tree.
Similar to the frame tree, but different. Two types of objects. Flows are the interior nodes, and fragments are the other.
Fragments are a rectangular piece of content, roughly corresponding to what the CSS spec calls boxes or fragments.
It does not necessarily match a DOM node or a DOM element. Those might be a sentence of text, but after line-breaking it becomes multiple fragments, one for each line.
Fragments are what the display list builder will make at the end of layout.
So we have text, image, canvas, and generic (Borders) fragments.
Fragments live inside of flows. A flow, to a CSS person, corresponds to a formatting context (roughly). So we have block flows and inline flows. A block flow has one fragment that draws a single box with its own fragment that draws its borders and backgrounds and then child flows for content. e.g., a div.
An inline flow has more options. It has no child flows - only fragments. Those are the inline content of the flow that is going to be laid out in the lines in the flow.
Fragments are in a flat list, which is a big difference between Servo and GEcko.
{{ ask mbrubeck for ascii image }}
The Gecko frame tree from a a box with text is split into a bunch of frames. The frames for the splits are parented under the breaks for each line.
In Servo, all of the text fragments for the leaves will be underneath the inline flow. There are no internal nodes.
So, if you have a span with other spans, we don't generate fragments for those - just the leaves. The span might have styles applied to it that are important for the children, so instead each of the children will have a stack of style, called its `inline-context`.
These are necessary for drawing the child. 

The downside is that you have to maintain inline contexts when splitting nodes. In theory, this could use more memory than the tree.
In practice, it's faster to maintain than splitting the tree. The contexts are in a flat list, which really helps cache.
So, if you have six nested spans, you have a stack six deep. But, they're shared with `Arc` pointed at the reference counted style objects. So there are not copies of the styles.
In complicated cases with a span with a background image behind the three nested spans, we know at each context what the rectangle is, so if there are nested spans the background image will be drawn once, not thrice. This is also how border drawing works.
Border drawing is not fully correct yet for inline fragments. It is more complicated, too, but in Gecko this is where continuation frames come up, which are also complicated.

There's a lot of code in flow construction.
During flow construction, starting at the bottom, you hit a text node that is an unscanned text fragment.
As you get up through the group of text nodes and are about to insert them into an inline flow as you go up the tree, you do text scanning.
It's based on gecko's text scanning code, so should be familiar.
This text scanner takes a list of consecutive unscanned text fragments and considers them a contiguous sequence and breaks them into text runs.
These runs are text you could render at once. It all has the same font, unicode script, etc. that text shaping depends on.
Then, we replace the unscanned text fragments in the flow with scanned text fragments. Scanned text fragments, instead of a string, are a slice of a text run. Have a reference counted pointer to the text run. So if we split it, they just have byte ranges, start, and end positions. We use this for line-breakign and BIDI text layout. If we need to break it, we take one scanned text fragment and split it into two. If the width of the line changes, we merge them back into one and re-run the splitting algorithm.
That is also where we do our checks for whitespace collapse, transformations to uppercase, etc.

Q: When do we get glyphs?
Also happens during scanning. Text shaping happens at this time.

Q: Caching upper casing?
No. We do cache shaping. Caching upper casing would probably be a perf hit.

Also, style calculation and flow tree construction are performed in parallel. Each of those steps create a flow construction result. There is no nsCSSFrameConstructor. There is a uniform thing where for every DOM node you create a flow construction result (ib-splits are complicated). At the parent node, it joins all of its children. This is what enables parallelism since you can do children in parallel. This is something that stylo will not have b/c the flow construction builds servo construction objects.

As you go down the tree, while one is doing style recalc, the others can begin flow construction at the same time.

# Three kinds of passes

The first pass is "grouped" with the flow construction. So the first "pass" (for intrinsic widths) somewhat happens during flow (aka frame) construction. WebKit computes intrinsic widths on-demand during reflow. This is different - we compute it up-front. That's because when we actually need it we may have some other flow that needs it. So we can't be racing on computing those sizes against parallelism. That does mean we may do more work computing those sizes, but due to parallelism and the short time for this pass is not an issue. If we needed a certain size early we could always have a goal and get it first.

This computes intrinsic widths - needed for floats, tables, etc. This is unspecified. There's a doc on dbaron.org that makes an attempt to do it. Our code basically follows his documents and posts to the mailing lists. There is a css-sizing module that is beginning to attempt to define this. However, the documents on dbaron.org are web compatible, where the spec is not yet.

The next pass is assigning inline/block-size. Separate top-down size (aka. width). boxes widths depend on parent width, so top-down. It appears to be mostly correct except for some of the speculation code. It generally determines how much width you have available.

Finally, block-size (height) is back up the tree. In CSS, usually flows heights depend on children's heights, so bottom-up. This is where line breaking occurs. It accounts for the majority of layout time, but style time still dominates this (and layout in general). We also do floats here. In general, we can't compute blocks sizes of paragraphs that come later. If you have paragraphs and their text wraps around floats, then paragraphs that come later cannot be laid out until earlier. You don't know whether a float will stick out into a subsequent paragraph, which would reduce the space for that paragraph. To handle that, we sequentialize parts of the tree. 
During bubble-widths, we compute whether text in paragraphs might flow around floats (flag is `contents_might_wrap_around_floats` (both left and right) and whether the floats could hang out of it). For those floats, you can't do block-size for those in parallel. So we defer block size until you get to the parent node, which is responsible for laying out its children sequentially.
The thing that saves us is that most floats are cleared, as we can reset the flag at that point and still get parallelism.
Also, many pages that use floats put the complicated stuff inside of floats. That can be done in parallel. The limitation is only that stuff around floats cannot be laid out in parallel. We also have special things for when floats flow into a margin that enables parallelism.
Most Servo bugs are in this area - interactions between block sizes, line breaking, floats, margin collapse, etc.

After layout is completed, we create the display list. We compute the final (page) position for everything and produce the display lists. This is a low-level list of the CSS items. It's constructs a tree of stacking contexts (sequentially because it's so fast). It's currently constructed for the whole page, but we're looking into reducing that to the display port.
The display port is 16 times the size of the viewport and outside of that we do not construct items. Basically, it helps for pages like the HTML spec. It's constructed so that you don't have to go back to layout when you scroll.
Display list construction is one file, taking styles and turning them into items. There are only about 6 display items.

We handle stacking contexts by just putting everything into the display lists as we encounter them. We then fix up the display list per the CSS spec.

# Incremental layout & optimizations

We have dirty bits. Don't do work if they're set. For each CSS property, we have a map of what kinds of damage it requires us to create. You can see this in incremental.rs.  The flow constructor will short-circuit if it sees display:none. We have a `servo_under_display_none` property that causes us to short-circuit. There are a bunch color where all you have to do is re-run display list construction. It does not care about old vs. new value right now. Could be smarter. e.g., `border-width` does not matter unless you have a `border-style`. We do have a special case where we need to propagate the info on borders if display is inline.

Q: do we short-circuit display:none in styles?
Not yet. We don't build frames, but we could probably skip styling. We could probably do it at the traversal level, but then we'd still have to handle the case where script queries it.

We also have restyle hints, which tell us if an attribute's change will affect the style to avoid restyle.

# position:fixed and position:absolute and the flow tree

They have special flags for `is_absolute_position`. They have a reference to their containing block. Since it can mess up parallelism, there is a special wrapper type that limits the properties you can access. They sit in the tree at their static position. It becomes a real mess when you get to inline absolutely positioned things. Because, the hypothetical box is inline even though the display is absolute. In that case, we have a special inline hypothetical block type to gather the information during layout.
 
When blocks iterate over their children, they basically ignore them. There are likely still some bugs around InlineAbsoluteHypothethical.
 
Q: If the containing block does not have a pointer to the absolute, how do you have an absolute thing with bottom:5px and its container is auto. How does it get to the bottom?
There are absolute descendants in the containing block so that they know about them.
 
# Anything special about input and textarea?
 
It's now handled in flow construction. It sees them and styles them with CSS. This happens in construct.rs. It generates a box with a text fragment. textarea is similar.
 
# Flow construction 


Where is the google doc?
https://docs.google.com/document/d/1NFmPPdv4OSSNo6oPWlQdgySMPpsG2l2CRcKV_e2tVig/edit
That doc will likely be heavily edited with these notes :-)

