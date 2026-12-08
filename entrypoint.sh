#!/bin/bash

echo "==================="

git congfig --globe user.name "${GITHUB_ACTOR}"
git congfig --globe user.email "${INPUT_EMAIL}"
git congfig --global --add safe directory /github/workspace

python3 usr/bin/feed.py

git add -A && git commit -m "update Feed"

git push --set-upstream origin main

echo "==================="
