#!/bin/sh
# Takes the hook program out of 115dkk/good-korean-claude, where its source and its tests are. Another version of it is another commit here.
set -eu
commit=1ef34e5222103994cea39c874182665caedfa9d4
cd "$(dirname "$0")/.."
git fetch --quiet --depth 1 https://github.com/115dkk/good-korean-claude "$commit"
git restore --source FETCH_HEAD --worktree -- bin
