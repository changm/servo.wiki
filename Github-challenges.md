We use GitHub today and enjoy it for its seamless git integration and especially its strong connection to the community, which makes it easier to get new volunteers. But, it has a number of challenges for us.

## Issue tracking

* Issues cannot be assigned to members outside the team of repository owners, making new contributors have a hard time getting involved in their first task.

* Non-repo owners cannot assign an issue, close an issue, tag an issue with labels, etc. This means that the repo owners have to perform all triage ourselves.

## Patch reviews

* When a new commit is added to a branch used as the source for a pull request, it is sometimes reported in the UI in the wrong time sequence order. This breaks some of our builder automation.

* Comments made on a commit are lost after a rebase.

* Comments made on a commit are not matched to a corresponding additional commit, for example when the original submitter fixes the thing being commented on.