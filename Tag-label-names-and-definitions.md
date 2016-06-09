Adopted from [the rust wiki](https://github.com/rust-lang/rust-wiki-backup/blob/master/Note-tag-label-names-and-definitions.md)

TODO: most of this needs to be filled out

We currently have 103 tags, listed at https://github.com/servo/servo/labels

| *TAGS LABELS*            |               Meaning                             |
|:-------------------------|:--------------------------------------------------|
| *AREA TAGS*              | What part of the code is relevant?                |
| A-cargo                  |                                                   |
| &nbsp;                                                                       |
| *BLOCKER TAGS*           |                                                   |
| &nbsp;                                                                       |
| *CONDITION TAGS*         |                                                   |
| &nbsp;                                                                       |
| *EFFORT TAGS*            | The expected complexity of fixing the issue       |
| E-easy                   | Straightforward. good first bug                   |
| E-less easy              | Variable, may require mentor. Solution should already be clearly described. |
| *IMPACT TAGS*            |                                                   |
| &nbsp;                                                                       |
| *LANGUAGE TAGS*          | The programming language necessary to fix the issue |
| L-css                    | CSS is required                                   |
| L-javascript             | Javascript is required                            |
| L-python                 | Python is required                                |
| &nbsp;                                                                       |
| *PLATFORM TAGS*          | The platform/operating system/hardware to which the issue applies |
| P-android                | Android devices                                   |
| P-embedded               | Any embedded hardware capable of running Servo    |
| P-freebsd                | The FreeBSD operating system                      |
| P-iOS                    | Any Apple device running iOS                      |
| P-linux                  | Any Linux OS capable of running Servo             |
| P-mac                    | Any version of OS X                               |
| P-nvidia                 | Any NVIDIA graphics card                          |
| P-windows                | Any version of Windows capable of running Servo   |
| &nbsp;                                                                       |
| *PR STATUS TAGS*         | The current status of any given pull request. Indicates what the expected next steps are. |
| S-awaiting-answer        | Someone asked a question that requires an answer. |
| S-awaiting-merge         | The PR is in the process of compiling and running tests on the automated CI. |
| S-awaiting-review        | There is new code that needs to be reviewed.      |
| S-blocked-on-external    | Something, somewhere else, needs to happen before this PR can be merged. |
| S-fails-tidy             | `./mach test-tidy` reported errors.               |
| S-fails-travis           | The automated build and tests on TravisCI did not succeed. |
| S-needs-code-changes     | Changes have not yet been made that were requested by a reviewer. |
| S-needs-decision         | A decision is required and has not been made.     |
| S-needs-new-owner        | The PR has been abandoned by the original author. |
| S-needs-rebase           | There are merge conflict errors.                  |
| S-needs-squash           | Some (or all) of the commits in the PR should be combined. |
| S-needs-tests            | New tests have been requested by a reviewer.      |
| S-tests-failed           | The changes caused existing tests to fail.        |
[1]: http://en.wikipedia.org/wiki/Finalizer
