---
name: cp
description: Commit and push the work just done, then move on to the next item. Use only when the owner's own message asks for it, as `/cp` or as "cp" or "commit and push" in the message.
---

`cp` runs only on the owner's request, and that request is the approval to commit and push the current work. `$ARGUMENTS`, when present, steers the commit message.

1. **Scope.** Run `git status` and `git diff` in every repo touched by the work just done. Run `git diff --cached --name-only` in its own call, before you stage anything, and read it. Then stage only this work's files, by path. When the index already holds files this work did not change, leave them staged, since another session may own them, and commit only this work's paths with `git commit -- <paths>`. Never run `git add -A`, `git add .` or `git commit -a`. Name every change you left out in your reply. The `&&` chain starts after this read: a printed list does not stop a commit.
2. **Ready.** Commit only when every check you started for this work has finished and passed. When the work changed code after its last green test, and `refactoring` has not been loaded since, load it and make the assessment first.
3. **Commit.** Write the message as a Conventional Commit, in the format the Commits rule sets, and in the repo's own voice: match `git log` for its scope names, tone, tense and length. End it with any attribution lines this session requires.
4. **Push** to the branch's upstream, setting it with `git push -u origin <branch>` when none exists. Done when `git status` reports the branch up to date with its remote, in every repo from step 1.
5. **Move on.** Start the next item of the current plan, map, ticket list or todo straight away. When no next item exists, say so and stop.
