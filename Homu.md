We use a bot powered by [Homu](http://homu.io/) to help automate testing and landing of [[pull requests|GitHub-workflow]] in our GitHub repositories.  The bot's username is @bors-servo.  (["bors"](http://graydon2.dreamwidth.org/1597.html) was the name the software that used to power this bot, before Homu.)

## Logs

Homu logs to ``/var/log/upstart/homu.log``

## Documentation

[homu.io](http://homu.io/) has a description of how Homu works, and the basic commands.

[Servo's Homu dashboard](http://build.servo.org/homu/) has a more complete command reference.  (Scroll to the "cheat sheet" at the bottom.)

## Current Status

Here are some of the pages 

* [Queue](http://build.servo.org/homu/queue/servo): Shows which PRs are waiting to be tested.  Approved PRs are tested in order of the PR number (lowest first).
* [BuildBot waterfall](http://build.servo.org/waterfall): Shows what each builder is building or testing right now, and the results of recent builds.