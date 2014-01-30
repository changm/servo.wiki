Extracted from: [(link)](https://groups.google.com/forum/#!topic/mozilla.dev.servo/n5znQnK297s)

1. Create a local branch:

`$ git checkout -b <local_branch> --track origin/master `

2. Code/hack/do stuff then commit:

`$ git commit -a `

3. Push local branch to your cloned repository: 

`$ git push <your_repository> <local_branch> `

4. Create a PR in GitHub (which also creates a Critic link automagically) 

5. Wait for reviewers' feedback - if something needs to be fixed, fix it in a separate patch: (step 2) and then push it to your cloned repository without forcing (step 3) 

6. After receiving "Accepted" in Critic, squash or fixup all your patches together (I usually do fixup, as I tend to provide complete commit changelog on the first patch): 

`$ git rebase -i origin/master `

7. Update origin/master, rebasing your local branch so you make sure your patch still applies correctly: 

`$ git pull --rebase `

8. Finally do a force push (and further ask for r? on #servo): 

`$ git push -f <your_repository> <local_branch> `
