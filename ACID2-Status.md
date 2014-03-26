## Current status
This is based on output from pcwalton's branch, which has everything but the fixed-layout tables support:
http://i.imgur.com/LzGnixV.png

Note that fixed layout shrinks the height of those bottom two elements:
http://imgur.com/OegjAao

## Remaining items:
- scalp needs stacking contexts to get fixed/absolute positioning working (pcwalton - status done http://i.imgur.com/mJEzKdk.png )
- pseudo-element PR to get the nose working (hyunejunkim - https://github.com/mozilla/servo/pull/1974, though this does not currently appear to load the ACID2 test or correctly render the nose)
- auto table-layout to get the chin fixed (june0cho - fixed in https://github.com/mozilla/servo/pull/1982, image at: http://imgur.com/NgcMiIB)
- bug at the bottom with a visible RED element that should be invisible

Final one is based around the font-size of 20em but overflow:hidden and height of 10px. 
Q: what are we missing something?
 ( https://gist.github.com/larsbergstrom/9774034#file-acid2-html-L113 )

A: I believe we need two things - something like the line-height changes in https://github.com/mozilla/servo/pull/1919 and support in tables for respecting the "strut" required for inline elements beyond just ScannedTextBox per http://www.w3.org/TR/CSS21/visudet.html#leading ).
That's consistent with Gecko: http://mxr.mozilla.org/mozilla-central/source/layout/generic/nsLineLayout.cpp#1399

## Additional links / notes

- pcwalton’s tracking-gist
https://gist.github.com/pcwalton/9557836

- ACID2 meta bug
https://github.com/mozilla/servo/issues/1366

- Absolutes are not shrinking to fit properly (line 2):
https://github.com/mozilla/servo/issues/1900

- Nose border not rendered properly:
https://github.com/mozilla/servo/issues/1902
(dupe of pseudo-elements, https://github.com/mozilla/servo/issues/1511)

- Margin collapse is wrong for the ACID2 smile (rows 10 and 11)
https://github.com/mozilla/servo/issues/1897

- .picture p + table + p rule is adding an extra display list in acid2
https://github.com/mozilla/servo/issues/1899

- Line height not set correctly in Acid2 row 12 (chin)
https://github.com/mozilla/servo/issues/1904

- ACID2: anonymous table cells not being laid out correctly (line 12)
https://github.com/mozilla/servo/issues/1981