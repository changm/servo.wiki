```
[17:38:19] <kmc> Valgrind was fairly useful; I ran it like valgrind --num-callers=50 --log-file=results/$N/valgrind.out --suppressions=../../notes/valgrind.suppression ./servo ../src/test/html/color-change-text.html
[17:38:35] <kmc> the suppressions file is at http://pastebin.mozilla.org/2695896 ; it just excludes things from i965_dri.so, and not very well
[17:43:00] <kmc> also you can edit src/compiler/rust/src/rt/memory_region.h and set RUSTRT_TRACK_ALLOCATIONS to 3 and then run with DETAILED_LEAKS=1
[17:43:14] <kmc> and also probably apply https://github.com/mozilla/rust/commit/2d82d9364c194d0ee6c46c378dfdb4d8b04a581a and the previous commit
[17:43:32] <kmc> and then when free goes wrong, it will print a backtrace of where that object was allocated
[17:43:43] <kmc> assuming you're talking about things allocated by the Rust RT and not by SpiderMonkey
[17:44:03] <kmc> alas I didn't find that information to be very useful; it's easy enough to guess where something was allocated, anyway, but hard to figure out where we failed to increment a refcount or something
```