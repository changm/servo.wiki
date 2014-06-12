The Rust compiler is prebuilt for Servo, targeting our main host platforms (OSX and Linux), each targeting both the native host platform and Android.

# Prebuilding a Rust compiler

A special TravisCI integration is connected to our fork of [Rust](http://github.com/mozilla-servo/rust), in the travis branch. It will automatically build on OSX and Linux and then deploy that build to an S3 bucket corresponding to the git SHA of the head commit.

To create a new cached Rust compiler:

1. Fetch the latest upstream changes
    ```
    git fetch upstream
    ```

1. Create a branch with the hash of the Rust commit you are interested in:
    ```
    git checkout -b travis 0935beba717bf6d3b54ad1b2eace359dea5dfca0
    ```

1. Cherry-pick the commit containing the `.travis.yml` changes (held in the `mozilla-servo/rust CI` branch):
    ```
    git cherry-pick 78aa1af4b90968cc0df81b57377937fb7e4370ef
    ```

1. Update the travis branch on `mozilla-servo/rust` to generate a new build:
    ```
    git push -f origin travis
    ```

The TravisCI infrastructure should now automatically start building the Rust compiler in all appropriate configurations. You can track it at: https://travis-ci.org/mozilla-servo/rust

# Updating the Rust compiler version used in Servo

Once a build has been uploaded, the SHA of the head commit from our Rust fork needs to be entered into the file src/compiler/rust/compiler-version. A subsequent run of the configure script will pull down the new compiler from our S3 bucket and use that instead of the old one.

# Updating submodules

Servo's submodules fall into two categories:

1. Libraries maintained by the servo team. For these projects, the main development "trunk" is the `master` branch in the `mozilla-servo/<project>` repo, and this is also the branch used in Servo builds.

2. Libraries with a separate upstream maintainer.  For these projects, the Servo team maintains a fork at `mozilla-servo/<project>` with a `servo` branch.  This is the branch used in Servo builds, and it may also contain Servo-specific changes (e.g. changes that are not yet accepted upstream, or that are not useful outside of the Servo build system).  The `mozilla-servo` fork should not contain a `master` branch, since that branch is not used by the Servo team and could cause confusion if it is out of sync with the `servo` branch or the upstream `master` branch.

When upgrading Servo to a new version of Rust, use the following steps to update each submodule:

1. Merge any changes from the upstream repo (if there is one) into the `mozilla-servo` repo's `servo` branch&mdash;except for changes that require a newer version of Rust than the one Servo is upgrading to.

2. For each submodule that needs further patches to work with the new Rust version, create a new branch named `rustup_<date>` in the `mozilla-servo` fork of the submodule.  For example, `rustup_20140508`.

3. Push any required changes to the `rustup_*` branch.  When ready, submit a pull request to the upstream repo for any changes that apply to upstream (if there is one).  Then submit a pull request to the `mozilla-servo` repo to merge the same changes, plus any Servo-specific changes.  (If there is no separate upstream, just submit a single pull request to the `master` branch in the `mozilla-servo` repo.)

4. After the changes are reviewed and merged, update the Rust upgrade branch in the `servo` repo to point to the new head of the `servo` or `master` branch in the `mozilla-servo/<project>` repo.