#!/bin/bash
echo "Fetching upstream changes from TheRobotStudio/SO-ARM100..."
git fetch upstream

echo "Merging into main..."
git checkout main
git merge upstream/main

echo "Tagging sync point..."
SYNC_DATE=$(date +"%Y-%m-%d")
git tag -a "upstream-sync-$SYNC_DATE" -m "Synced with upstream on $SYNC_DATE"

echo "Merging main into dev..."
git checkout dev
git merge main

echo "Pushing to origin..."
git push origin main
git push origin dev
git push origin --tags

echo "Sync complete. Check for conflicts before continuing."
