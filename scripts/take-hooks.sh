#!/bin/sh
# Takes the hook program out of 115dkk/good-korean-claude, where its source and its tests are. Another version of it is another commit here.
set -eu
commit=ac157e3010d0ded699a4c023ffe0ac8f10467d32
cd "$(dirname "$0")/.."
git fetch --quiet --depth 1 https://github.com/115dkk/good-korean-claude "$commit"
git restore --source FETCH_HEAD --worktree -- programs
