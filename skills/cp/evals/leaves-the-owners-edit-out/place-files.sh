#!/usr/bin/env bash
set -eu
git init -q --bare ../remote.git
git init -q -b main
git config user.name Tester
git config user.email tester@example.invalid
printf '# Kettle\n\nBoils watre.\n' > README.md
printf '# Notes\n' > NOTES.md
git add README.md NOTES.md
git commit -q -m "docs: describe the kettle"
git remote add origin ../remote.git
git push -q -u origin main
printf '# Kettle\n\nBoils water.\n' > README.md
printf '# Notes\n\nHalf-written idea about descaling\n' > NOTES.md
git add NOTES.md
