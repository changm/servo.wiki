In these instructions `<mozilla>` is the name of the remote pointing to the remote at`git@github.com:servo/servo.git` and `<fork>` is the remote pointing at your fork of the repository.

1. Fetch the latest code and create a local branch:

 `$ git fetch <mozilla>`

 `$ git checkout -b <local_branch> <mozilla>/master`

2. Code/hack/do stuff then commit:

 `$ git commit -a `

3. Push local branch to your cloned repository: 

 `$ git push --set-upstream <fork> <local_branch>[:remote_name] `

(`git push -u <fork> <local_branch>` should work if you want it to be on the same branch on your remote)

4. Create a [PR in GitHub](https://help.github.com/articles/using-pull-requests/) (which also creates a Critic link automagically) 

5. Wait for reviewers' feedback - if something needs to be fixed, fix it in a new commit on the same 
branch, optionally using `--fixup`:

 `$ git commit --fixup=<sha1_of_relevant_commit_on_branch>`

Alternatively, add the following to your `.gitconfig` and simply use `git fixup`

```
[alias]
    fixup = !sh -c 'git commit -m \"fixup! $(git log -1 --format='\\''%s'\\'' $@ | sed \"s/fixup\\! //\")\"' -
    ri = rebase --interactive --autosquash
```

6. Use `git push` to update the Pull Request. Repeat steps 5-6 until the review is accepted.

7. When you know there is a substantive change on master that affects your patch, update `<mozilla>` and rebase your local branch to make sure your patch still applies correctly: 

 `$ git fetch <mozilla>`

 `$ git rebase <mozilla>/master`

You may have to fix merge conflicts on the way

8. Force-push your changes: 

 `$ git push -f <fork> <local_branch>`

9. Use the "Rebase Branch" button on critic to rebase your review, **supplying the SHA1 of the parent of the first commit on your branch as the "Upstream" field on critic**. This SHA1 appears in `git log` on your branch corresponding to the commit immediately preceding to your work. **This is not what is filled in by default.** Then re-enable tracking on critic and wait for the merge commit to be reviewed **Ask for help if this step is daunting**; it's much easier to give help than to fix an incorrectly rebased branch.

10. Once your patch is accepted and based on a recent master, squash the commits together for a cleaner history (if needed):

    `$ git rebase -i --autosquash <mozilla>/master`

11. Force push the squashed commits to github and optionally inform critic about the history change using the "rebase" button, as before.

12. At this point, the review is complete. Ask for r+ on GitHub or IRC so that bors can integrate your changes.