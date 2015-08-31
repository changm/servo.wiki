#To enable Homu on a repo

1) Add the repo in the [homu/cfg.toml](https://github.com/servo/saltfs/blob/master/homu/cfg.toml) by adding to the list as ('$owner', '$repo')

2) Add a webhook for `http://build.servo.org:54856/github` to the repo webhooks (in the GitHub user interface) for push,pull request, and issue comments with the secret key (see private data pillar for the key). Consider excluding master to reduce unnecessary builds, as discussed [here](https://github.com/servo/saltfs/issues/59).

3) Add a webhook in `.travis.yml` in the repo pointing at `http://build.servo.org:54856/travis`. See [html5ever](https://github.com/servo/html5ever/blob/master/.travis.yml) for an example.

As an alternative to steps 2 and 3, you can ask @metajack to run his configuration script. The script necessarily has some secrets in it, so it isn't publicly available right now.

Additionally you may need to reset the travis token and associated user in the travis service in the github admin panel for the repo. (use bors-servo as the user).

(information from https://github.com/servo/saltfs/pull/40)

