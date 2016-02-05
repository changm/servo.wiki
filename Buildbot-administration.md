## Salt

We use SaltStack to configure our build master and the slaves. The sources are at: https://github.com/servo/saltfs/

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
- servo-master: 96.126.125.232
- servo-linux-android1: 72.14.176.110
- servo-head: 96.126.114.185
- servo-linux1: 52.88.241.130
- servo-linux2: 52.11.58.66

Linux builders are Linode 8GB machines, with 8GB of RAM and 6 cores. The OSX builders are MacStadium quad core mac minis with 8GB of RAM. The Linux "head" builder is a Linode 4GB machine with 4GB of RAM and 4 cores.

# Setting up a new build slave

## Linux

:warning: Setting up a master requires additional steps, these instructions only set up a minion.

Install the Salt minion:
```console
# curl https://raw.githubusercontent.com/servo/saltfs/master/.travis/install_salt | sh -s linux
```
Configure and start the Salt minion:
```console
# echo '96.126.125.232 salt' >> /etc/hosts
# printf 'linux10' > /etc/salt/minion_id # replace linux10 with the hostname of the machine
# service salt-minion restart
```

## OSX

```
install latest Xcode and commandline tools from the Appstore
sudo xcodebuild -license

install brew: 
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
brew install git
echo export PATH='/usr/local/bin:$PATH' >> ~/.bash_profile
source ~/.bash_profile
brew doctor (should say you are good to go)
sudo easy_install -s /usr/bin pip
curl https://raw.githubusercontent.com/servo/saltfs/master/.travis/install_salt | sh -s osx
curl -O https://raw.githubusercontent.com/saltstack/salt/develop/pkg/darwin/com.saltstack.salt.minion.plist
add     <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
        <key>HOME</key>
        <string>/Users/administrator</string>
    </dict>
right after the Label section
sudo cp com.saltstack.salt.minion.plist /Library/LaunchDaemons/
sudo bash -c "echo '96.126.125.232 salt' >> /etc/hosts"
sudo mkdir /etc/salt
sudo mkdir /var/log/salt
sudo salt-run launchd.write_launchd_plist salt-minion
edit /etc/salt/minion and set `id: servo-mac$N` where $N is the number of the slave
sudo launchctl load -w /Library/LaunchDaemons/com.saltstack.salt.minion.plist
set screen resolution to 1280x960 or else reftests will fail randomly
Create a standard user named 'Tom Servo', account name servo, give him a password, and log in. 
Set up to autologin on reboot. LEAVE LOGGED IN (else reftests will fail)
Do the following to stop coreaudiod from using 100% of a cpu:
sudo launchctl load -w /system/library/launchdaemons/com.apple.blued.plist
```

## OSX OpenSSL

We currently dynamically link against OpenSSL, which is amazingly old on OSX. To update it, do:
```
brew update
brew install openssl
brew link --force openssl
```
If `openssl version` still reports a very old version (i.e., one that isn't the same as homebrew just installed), you will need to override a final symlink:
```
sudo rm /usr/bin/openssl
sudo ln -s /usr/local/Cellar/openssl/VERSION/bin/openssl /usr/bin/openssl
```


## OSX maxfiles

The default OSX `maxfiles` setting is too small for our web platform tests runs and needs to be increased, as below. This may need to be re-performed after OS upgrades (even dot-releases), as Apple tends to reset all the things.

```
echo 'kern.maxfiles=60000\nkern.maxfilesperproc=20000\nkern.ipc.somaxconn=2048' | sudo tee -a /etc/sysctl.conf
echo -e 'limit maxfiles 8192 20480\nlimit maxproc 1000 2000' | sudo tee -a /etc/launchd.conf
echo 'ulimit -n 10240' | sudo tee -a /etc/profile
```

## Enabling a build slave for the first time

On master use `salt-key -L` to list pending minon keys. Then use `salt-key -a KEY` to accept new minion keys.

Verify by logging in to the master and doing `salt '*' test.ping`. Should see results from all minons.

After adding it to common.sls, do `salt servo-NEWMACHINE state.highstate` to install of the dependencies.

Finally, add it as appropriate to the buildbot master.cfg file and then run `salt servo-master state.highstate` to restart buildbot. Check the /home/servo/buildbot logs to ensure it started property and can see the new machine.

## File configuration notes on servo-master

```
file_roots:
  base:
    - /srv/salt
    
pillar_roots:
  base:
    - /srv/pillar
```

credentials need to go into /srv/pillar/

# Adding another build flavor

- <del>bors/bors.cfg needs to know about the build flavor (its string name from master.cfg below)</del><ins>homu???</ins>
- buildbot/master/master.cfg should add another type of build, hooked up in all the same ways as e.g., "mac1"
- salt servo-master state.highstate

# Making changes
## Recommended
The best way to make changes is to try them out locally, shepard them through the review and pull request process, then apply them in production.

Clone the [servo/saltfs](https://github.com/servo/saltfs/) repo locally and create a new branch:

```console
$ git clone git@github.com:servo/saltfs.git servo-saltfs
$ cd servo-saltfs
$ git checkout -b new-feature
```

Make changes as needed, and test them using [Vagrant](https://vagrantup.com). A Vagrantfile is included in the [servo/saltfs](https://github.com/servo/saltfs/) repo. Each node type has a corresponding Vagrant target, and Vagrant will run the Salt states when provisioning. Run `vagrant up` (or you can specify just one target, e.g. `vagrant up servo-master`), and wait for the highstate to run. You can login to the VM with e.g. `vagrant ssh servo-master` if you need to debug.

:dash: [vagrant-cachier](http://fgrehm.viewdocs.io/vagrant-cachier/) is recommended to make running highstates faster by caching downloaded packages. The Vagrantfile will automatically take advantage of it: run ```vagrant plugin install vagrant-cachier``` to install it.

:warning: Vagrant's Salt provisioner is currently broken, awaiting two pull requests: [#1](https://github.com/mitchellh/vagrant/pull/6473), [#2](https://github.com/mitchellh/vagrant/pull/6474). You can apply these patches to your local Vagrant installation if you wish until they get accepted and released upstream.

Once you're happy, `git commit` your changes, `git push` them up to a fork of the saltfs repo on Github, and [open a pull request](https://github.com/servo/saltfs/compare).

## Discouraged

It's sometimes easiest to iterate on changes directly on servo-master.servo.org. If you make local edits to the state tree (`/srv/salt/`), make sure you push them upstream:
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
# salt servo-master state.highstate test=True
```

Then, if homu is not running anything, update all the machines with:
```console
# salt servo-master state.highstate
```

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

If homu is not picking up changes in state for PRs properly, you can do:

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

If there are any EC2 instances connected, make SURE to use the "graceful shutdown" button. This button will cause the EC2 instance to shut down correctly and be restarted once buildbot comes back. If you do NOT do this, the latent instance will hang around, fail to connect to the buildbot, and require admin intervention to clean up.

# Handling low disk space

Just delete logs over 5 days old from the builders that have massive logs.

```console
# find /home/servo/buildbot/master/linux-rel -mtime +5 -exec rm -rf {} \;
# find /home/servo/buildbot/master/mac-rel-wpt -mtime +5 -exec rm -rf {} \;
# find /home/servo/buildbot/master/mac-rel-css -mtime +5 -exec rm -rf {} \;
```

# Dealing with linode hiccups/DDOSes / "stuck" homu

Go to the servo/servo page as an administrator and look at the webhooks on settings. For both of the ones tied into build.servo.org, check for any messages that could not be delivered and go ahead and deliver them.

Alternatively, in homu, click on Synchronize. There will be some PRs marked as pending that have no builds going in buildbot. Close or otherwise cancel those PRs and once there is nothing pending, homu will move on to the next one.