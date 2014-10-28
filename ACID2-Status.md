## Current status

Servo ACID2 is currently able to render ACID2 correctly except for the nose, which is offset vertically by 1px.  There is a tweaked reftest in the tree to ensure that nothing else regresses.  (TODO: File and link to issue about nose offset.)

We have seen issues rendering the eyes on some machines, apparently caused by problems compositing on certain graphics drivers.  If you see incorrect rendering on ACID2, please file an issue including details of your OS and graphics hardware, and a screenshot.  (TODO: File and link to issue about compositing bug.)