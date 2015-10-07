#To enable Homu on a repo

1) Add the repo in the [homu/cfg.toml](https://github.com/servo/saltfs/blob/master/homu/cfg.toml) by adding to the list as ('$owner', '$repo'). If the repo is built with Travis CI, add it to `travis_repos`; if built with Buildbot add it to `buildbot_repos`.

2) Add a webhook for `http://build.servo.org:54856/github` to the repo webhooks (in the GitHub user interface) for `push`, `pull request`, and `issue comment` with the secret key (see [[private data pillar|Buildbot administration]] for the key). Consider excluding master to reduce unnecessary builds, as discussed [here](https://github.com/servo/saltfs/issues/59).

3) Add a webhook in `.travis.yml` in the repo pointing at `http://build.servo.org:54856/travis`. See [html5ever](https://github.com/servo/html5ever/blob/master/.travis.yml) for an example.

As an alternative to steps 2 and 3, you can ask @metajack to run his configuration script. The script necessarily has some secrets in it, but a sanitized version is here:
https://gist.github.com/metajack/59c258c6a400601aece3

Additionally you may need to reset the travis token and associated user in the travis service in the github admin panel for the repo. (use bors-servo as the user). The scripts above do this for you.

(information from https://github.com/servo/saltfs/pull/40)

4) Synchronize Homu. The new repo should appear at http://build.servo.org/homu/ now. Click it and then hit synchronize. It will trigger homu to grab data for existing PRs (otherwise it will only see new ones).

5) Test by letting Homu integrate the PR for step 3. If it can successfully land the PR with the `.travis.yml` changes to enable Homu, you know it's all working.

## Moving a repo from buildbot to travis

1) See #1 above, also remove the entry from the list of buildbot repos.

2) See #3 above.

3) Remove the `build.servo.org:9010` hook.

4) Land the PR, check that travis ran the build and buildbot didn't.