In these instructions `<mozilla>` is the name of the remote pointing to the remote at`git@github.com:mozilla/servo.git` and `<fork>` is the remote pointing at your fork of the repository.

1. Fetch the latest code and create a local branch:

 `$ git fetch <mozilla>`

 `$ git checkout -b <local_branch> <mozilla>/master`

2. Code/hack/do stuff then commit:

 `$ git commit -a `

3. Push local branch to your cloned repository: 

 `$ git push --set-upstream <fork> <local_branch>[:remote_name] `

4. Create a PR in GitHub (which also creates a Critic link automagically) 

5. Wait for reviewers' feedback - if something needs to be fixed, fix it in a new commit on the same 
branch, optionally using `--fixup`:

 `$ git commit --fixup=<sha1_of_first_commit_on_branch>`

6. Use `git push` to update the Pull Request. Repeat steps 5-6 until the review is accepted.

7. Once you patch is accepted, or when you know there is a substantive change on master that affects your patch, update `<mozilla>`, rebasing your local branch so you make sure your patch still applies correctly: 

 `$ git fetch <mozilla>`

 `$ git rebase <mozilla>/master`

8. Force-push your changes: 

 `$ git push -f `

9. Use the "Rebase Branch" button on critic to rebase your review, supplying the SHA1 of the parent of the first commit on your branch as the "Upstream" field on critic. Then re-enable tracking on critic and wait for the merge commit to be reviewed *Ask for help if this step is daunting*; it's much easier to give help than to fix an incorrectly rebased branch.

10. Once your patch is accepted and based on a recent master, squash the commits together for a cleaner history:

    `$ git rebase -i --autosquash <mozilla>/master`

11. Force push the squashed commits to github and optionally inform critic about the history change using the "rebase" button, as before.

12. Once the review is complete and you have pushed a squashed branch based on master, ask for r+ on GitHub so that bors can integrate your changes.