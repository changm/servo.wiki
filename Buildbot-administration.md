## Salt

We use SaltStack to configure our build master and the slaves. The sources are at: https://github.com/servo/saltfs/ . See the [[SaltStack Administration]] page for more information.


## Homu (previously Bors)

Homu is the service that watches our PRs for approvals and shepherds them into the buildbot queue. Its sources are at: https://github.com/barosl/homu

It runs.

When updating Homu, it's safer to move the Homu directory to homu_old then allow Homu to recreate it from scratch. This mimics the environment in which the updates were tested. 

The queue of jobs can be seen at: http://build.servo.org/homu/queue/all

## Buildbot Builders

Their status can be viewed at: http://build.servo.org/buildslaves

Buildbot log files can be found on the individual machines at: /home/servo/buildbot/(master|slave)/twistd.log

If you need access, create a PR against https://github.com/servo/saltfs/, including your account in the common/map.jinja file and SSH pubkey in the common/ssh folder. To access the machines, log in as `root` on Linux or OSX; there are no individual accounts on slaves. If you need to test something (e.g., a reftest failure) make sure to `su - servo` to simulate the space.

### IP addresses
- servo-mac1: 208.52.161.130
- servo-mac2: 208.52.161.128
- servo-mac3 63.135.170.19
- servo-master1:  52.37.76.55
- servo-linux1: 52.88.241.130
- servo-linux2: 52.11.58.66
- servo-linux-cross1: 52.36.147.44
- servo-linux-cross2: 52.37.172.87

Decommissioned hosts: 
- servo-master0: 96.126.125.232

The OSX builders are MacStadium quad core mac minis with 8GB of RAM. The Linux machines are EC2 machines (with varying specs?).

# Setting up a new build slave

Follow the instructions for [adding a Salt minion](https://github.com/servo/servo/wiki/SaltStack-Administration#adding-minions). 

Finally, add it as appropriate to the buildbot master.cfg file and then run `salt servo-master1 state.highstate` to restart buildbot. Check the /home/servo/buildbot logs to ensure it started property and can see the new machine.

# Adding another build flavor

- <del>bors/bors.cfg needs to know about the build flavor (its string name from master.cfg below)</del><ins>homu???</ins>
- buildbot/master/master.cfg should add another type of build, hooked up in all the same ways as e.g., "mac1"
- salt servo-master1 state.highstate

# Making changes
## Recommended: Test locally with Vagrant

:exclamation: The Vagrantfile is currently broken, please see https://github.com/servo/saltfs/pull/394 for the fix until it gets reviewed and merged. :exclamation: 

The best way to make changes is to try them out locally, shepherd them through the review and pull request process, then apply them in production.

Clone the [servo/saltfs](https://github.com/servo/saltfs/) repo locally and create a new branch:

```console
$ git clone git@github.com:servo/saltfs.git servo-saltfs
$ cd servo-saltfs
$ git checkout -b new-feature
```

Make changes as needed, and test them using [Vagrant](https://vagrantup.com), version 1.8 or better (Ubuntu may still have 1.7.x). A Vagrantfile is included in the [servo/saltfs](https://github.com/servo/saltfs/) repo. Each node type has a corresponding Vagrant target, and Vagrant will run the Salt states when provisioning. For example, you might run these commands from within your checkout of the saltfs repo (same directory as the Vagrantfile):

```console
$ vagrant up # start all VMs configured in Vagrantfile, alternately `vagrant up servo-master1` to start just one
$ vagrant ssh servo-master1 # Connect to the running VM
(vagrant)$ sudo salt-call state.highstate --local --id=servo-linux1 # Run salt on the servo-linux1 node
(vagrant)$ exit
$ vagrant provision servo-master1 # Re-run the highstate on the servo-master1 VM
$ vagrant halt # halt all running VMs
```

Note that Salt states are [should be] idempotent, so you can run the highstate as many times as you want. Remember to re-run the highstate command to apply your changes to your VMs after you edit their config files.
If you're making changes, please run the highstate at least twice to ensure this invariant.

:warning: The Vagrantfile gives each VM 1 GB of memory, which is enough to run a highstate but not enough to build Servo. If you need to build Servo, edit the Vagrantfile locally to allot 4 GB (remember not to commit this change!):
```ruby
vbox.memory = 4096
```

:dash: [vagrant-cachier](http://fgrehm.viewdocs.io/vagrant-cachier/) is recommended to make running highstates faster by caching downloaded packages. The Vagrantfile will automatically take advantage of it: run ```vagrant plugin install vagrant-cachier``` to install it.

There's also a test script that currently has a few lints; it requires Python 3.5 and can be run as follows:
```
./test.py
```

Once you're happy, `git commit` your changes, `git push` them up to a fork of the saltfs repo on Github, and [open a pull request](https://github.com/servo/saltfs/compare).

## Discouraged: Testing in production

It's sometimes easiest to iterate on changes directly on servo-master1.servo.org. If you make local edits to the state tree (`/srv/salt/`), make sure you push them upstream:
```console
# git commit -am 'Integrated new cowsay feature'
# git push origin master
```

## Testing changes

It's often useful to run Salt in test (dry run) mode to verify changes. There are two ways to run Salt. 

### Remote
The first is to log in to the master machine and issue commands:
```console
# salt '*' state.highstate test=True
```
The '*' is a glob which means to run a highstate on all of the minions; you can specify just one minion ID instead to only run a highstate on that minion. ([More complicated targeting is also available.](https://docs.saltstack.com/en/2015.5/ref/cli/index.html#using-the-salt-commandhttps://docs.saltstack.com/en/2015.5/ref/cli/index.html#using-the-salt-command))

### Local
The second is to log in to a single machine and run Salt completely locally.

:memo: Make sure you're logged in as root or use sudo when doing this! ```salt-call``` needs to run as root.
```console
# salt-call state.highstate test=True
```
This has the same effect as running ```salt that-minions-id state.highstate test=True``` from the master, but Salt will additionally print out debug information as it runs each state, which can be helpful when debugging.

The above will reach out and pull down the state tree and relevant pillar info from the Salt master. You can also use a local state and pillar tree, i.e. for testing changes. First, create local copies of the state tree and pillar tree. The location doesn't matter, but let's say you put them in ```/tmp/salt/states``` and ```/tmp/salt/pillars```. You can make any changes you'd like to test. Then, to run a highstate completely locally, run:
```console
# salt-call --local --file-root=/tmp/salt/states --pillar-root=/tmp/salt/pillars state.highstate test=True
```
Change the folder paths as necessary.

:memo: Because of the test=True, Salt will figure out and tell you what it would do, but no actions will actually be performed! This is useful when you're trying to get a state to work, but if you actually want to make changes, don't include the test=True, which will run each state for real.

:warning: This is great for one-off testing because you have local versions of the Salt states and pillars that you can tweak without affecting any other machines, but it can be easy to get out of sync with other machines. If you make any kind of permanent change, make sure it finds it way into the saltfs repo to make it repeatable!

## Applying changes

Log into the machine and do:
```console
# cd /srv/salt
# git fetch origin
# git merge --ff-only origin/master
```

Always verify the changes to be applied with
```console
# salt servo-master1 state.highstate test=True
```

Use this command to actually apply changes:
```console
# salt servo-master1 state.highstate
```

If there are Buildbot configuration changes, the Buildbot master must be [manually restarted](https://github.com/servo/servo/wiki/Buildbot-administration#dealing-with-troubles). See https://github.com/servo/saltfs/issues/304 for more information about handling this automatically in the future.

:warning: Wait until Buildbot is not currently running a job before restarting!

Afterwards, always verify that the services are working by tailing the homu and buildbot logs:
```console
# less +F /var/log/upstart/homu.log
# less +F /home/servo/buildbot/master/twistd.log
```

# Seekrits

Secret passwords and account information are stored at the following, secured location:
https://docs.google.com/document/d/1bJfq47eGfipX0R-S6rwe8InVNM7TspwlBZiPD7pRvDo/edit

The Secrets document also contains the URL to sign into the Servo AWS account. 
Any AWS account signin URL can be constructed in the form 
`<account ID number>.signin.aws.amazon.com/console` . The account ID number can be found
in the user's fully qualified IAM ID, which looks like
`ID: arn:aws:iam::<account ID number>:user/<username>`


# Dealing with troubles

If homu is not picking up changes in state for PRs properly, you should first click the Synchronize button in homu for the repo. If that does not work, homu may be restarted by doing:

```console
# service homu restart
```

If a build is aborted due to a lost client machine, first go to the waterfall view (http://build.servo.org/waterfall), then click on the build that was aborted. Finally, click on the Rebuild button.

If you need to update the buildbot master with new configuration information or reset the builder info, the most graceful way is to do:

```console
# su - servo
# buildbot restart --clean --nodaemon /home/servo/buildbot/master &
```

This will wait until the current builds are finished and then restart the buildbot master, hopefully not losing any in-progress information or disconnecting clients unexpectedly.

WITH EXTREME CAUTION, if the buildbot master appears to be in a very bad state, you can restart it with:

```console
# service buildbot-master restart
```

Note that if buildbot has crashed for some reason, the PID file it leaves behind must be removed or else it will refuse to restart, thinking there is another buildbot-master process running. Run this before restarting:
```console
# rm /home/servo/buildbot/master/twistd.pid
```

# Handling low disk space

There is a scheduled job to delete logs over 5 days old each night on each builder,
so hopefully this doesn't happen. If disk space does get low, run the following
to delete logs over 5 days old from the builders that have massive logs:

```console
# find /home/servo/buildbot/master/linux-rel -mtime +5 -exec rm -rf {} \;
# find /home/servo/buildbot/master/mac-rel-wpt -mtime +5 -exec rm -rf {} \;
# find /home/servo/buildbot/master/mac-rel-css -mtime +5 -exec rm -rf {} \;
```

# Dealing with hosting hiccups/DDOSes / "stuck" homu

Go to the servo/servo page as an administrator and look at the webhooks on settings. For both of the ones tied into build.servo.org, check for any messages that could not be delivered and go ahead and deliver them.

Alternatively, in homu, click on Synchronize. There will be some PRs marked as pending that have no builds going in buildbot. Close or otherwise cancel those PRs and once there is nothing pending, homu will move on to the next one.