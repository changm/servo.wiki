## Salt

We use SaltStack to configure our build master and the slaves. The sources are at: https://github.com/servo/saltfs/

## Homu (previously Bors)

Homu is the service that watches our PRs for approvals and shepherds them into the buildbot queue. Its sources are at: https://github.com/barosl/homu

It runs.

The queue of jobs can be seen at: http://build.servo.org/homu/queue/all

## Buildbot Builders

Their status can be viewed at: http://build.servo.org/buildslaves

Buildbot log files can be found on the individual machines at: /home/servo/buildbot/(master|slave)/twistd.log

If you need access, create a PR against https://github.com/servo/saltfs/, including your account in the common/map.jinja file and SSH pubkey in the common/ssh folder. To access the machines, log in as `root` on Linux or `Administrator` on OSX; there are no individual accounts on slaves. If you need to test something (e.g., a reftest failure) make sure to `su - servo` to simulate the space.

### IP addresses
- servo-mac1: 208.52.161.130
- servo-mac2: 208.52.161.128
- servo-mac3 63.135.170.19
- servo-master: 96.126.125.232
- servo-linux-android1: 72.14.176.110
- servo-head: 96.126.114.185

Linux builders are Linode 8GB machines, with 8GB of RAM and 6 cores. The OSX builders are MacStadium quad core mac minis with 8GB of RAM. The Linux "head" builder is a Linode 4GB machine with 4GB of RAM and 4 cores.

There is also an EC2 machine that is used for the non-cross Linux builds, but it does not have a stable IP.

# Setting up a new build slave

## Linux

```
add-apt-repository -y ppa:saltstack/salt
apt-get update
if on master machine: apt-get install salt-master
apt-get install salt-minion
echo '96.126.125.232 salt' >> /etc/hosts
edit /etc/salt/minon_id to have the name of the machine (e.g., servo-linux1)
service salt-minion restart
```

## OSX

```
install brew: 
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
install latest Xcode command line tools from https://developer.apple.com/downloads
hdiutil attach command_line_tools_for_osx_mountain_lion_april_2014.dmg 
sudo installer -pkg /Volumes/Command\ Line\ Tools\ \(Mountain\ Lion\)/Command\ Line\ Tools\ \(Mountain\ Lion\).mpkg -target /
brew install git
 echo export PATH='/usr/local/bin:$PATH' >> ~/.bash_profile
logout and back in
brew doctor (should say you are good to go)
sudo easy_install -s /usr/bin pip
brew install saltstack
curl -O https://raw.githubusercontent.com/saltstack/salt/develop/pkg/darwin/com.saltstack.salt.minion.plist
add     <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
        <key>HOME</key>
        <string>/Users/administrator</string>
    </dict>
right after the Label section
sudo salt-run launchd.write_launchd_plist salt-minion
sudo cp com.saltstack.salt.minion.plist /Library/LaunchDaemons/
sudo bash -c "echo '96.126.125.232 salt' >> /etc/hosts"
edit /etc/salt/minion and set `id: servo-mac$N` where $N is the number of the slave
sudo launchctl load -w /Library/LaunchDaemons/com.saltstack.salt.minion.plist
install xcode 5.1.1 from developer.apple.com
sudo xcodebuild -license (and agree)
set screen resolution to 1280x960 or else reftests will fail randomly
Create a standard user named 'Tom Servo', give him the same password as admin below, and log in. 
Set up to autologin on reboot. LEAVE LOGGED IN (else reftests will fail)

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

# Making changes in general

It's sometimes easiest to iterate on changes directly on servo-master.servo.org. I log into the machine and do:
```
cd /srv/salt
git fetch origin
git merge --ff-only origin/master
```

Then, if homu is not running anything, I will update the machines by doing:
```
salt servo-master state.highstate
```

ALWAYS verify that the services are working by looking at the tail of the logs at:
```
/var/log/upstart/homu.log
/home/servo/buildbot/master/twistd.log
```

If you make local edits to that tree, you can just do:
```
git commit -am
git push origin master
```
And enter your credentials.

# Seekrits

Secret passwords and account information are stored at the following, secured location:
https://docs.google.com/document/d/1bJfq47eGfipX0R-S6rwe8InVNM7TspwlBZiPD7pRvDo/edit

# Kicking buildbot

For a variety of ailments:

```sh
service buildbot-master restart
```