---
name: cp
description: Commit and push the work just done, then move on to the next item. Use only when the owner's own message asks for it, as `/cp` or as "cp" or "commit and push" in the message.
user-invocable: true
---

`cp` runs only on the owner's request, and that request is the approval to commit and push the current work. `$ARGUMENTS`, when present, steers the commit message.

1. **Scope.** Run `git status` and `git diff` in every repo touched by the work just done. Stage the changes that belong to that work; leave unrelated changes unstaged and name them in your reply.
2. **Commit.** Write the message as a Conventional Commit, in the format the Commits rule sets, and in the repo's own voice: match `git log` for its scope names, tone, tense and length. End it with any attribution lines this session requires.
3. **Push** to the branch's upstream, setting it with `git push -u origin <branch>` when none exists. Done when `git status` reports the branch up to date with its remote, in every repo from step 1.
4. **Move on.** Start the next item of the current plan, map, ticket list or todo straight away. When no next item exists, say so and stop.
