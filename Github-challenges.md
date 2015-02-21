We (and the [Rust](https://github.com/rust-lang/rust) team) use GitHub today and enjoy it for its seamless git integration and especially its strong connection to the community, which makes it easier to get new volunteers. But, it has a number of challenges for us.

## Issue tracking

* Issues cannot be assigned to members outside the team of repository owners, making new contributors have a hard time getting involved in their first task.

* Non-repo owners cannot assign an issue, close an issue, tag an issue with labels, etc. This means that the repo owners have to perform all triage ourselves.

## Patch reviews

* When a new commit is added to a branch used as the source for a pull request, it is sometimes reported in the UI in the wrong time sequence order. This breaks some of our builder [automation](https://github.com/graydon/bors).

* Comments made on a commit are lost after a rebase.

* Comments made on a commit are not matched to a corresponding additional commit, for example when the original submitter fixes the thing being commented on.

* Commit comments are lost a month after the commit if the contributing branch is deleted.

* It's impossible to track "parts of this are reviewed" vs. "parts of this have not been"

* Spam of one email per comment, which can be a lot for any non-trivial PR.

## External review tool integration

If we use an external tool like [Critic](https://critic.hoppipolla.co.uk/), which addresses many of the above GitHub issues, that brings some issues of its own.

* It would be nice for the external tool's status (e.g., number of pending issues to resolve; percentage of PR reviewed, etc.) in the GitHub PR page.

## Search

* The wiki is not searched by the search box at the top of the page, meaning you have to look manually through each page in the wiki for what you want or use `site:github.com/org/project` on external search engine queries.

## Attachments

* Issue reporters have no way to attach their HTML/JS/CSS that shows the bug involved to the issue.