## Bors

Bors is the service that watches our PRs for approvals and shephards them into the buildbot queue. Its sources are at: https://github.com/graydon/bors

## Buildbot master

Buildbot is the automated system that notices when bors has marked a PR for testing and merge. Its server is: buildbot-master-servo-01.srv.servo.releng.use1.mozilla.com (note: requires Mozilla VPN access).
The buildbot sources are in /builds/buildbot/servo1. 
Usually, "make reconfig" or "make restart" is a good first step (the latter will interrupt running builds though).