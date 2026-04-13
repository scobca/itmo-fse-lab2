#!/bin/bash

commit_message="${1:-default_commit_message}"
source_folder="${2:-}"

# Check if source_folder param is empty
if [[ -z "$source_folder" ]]; then
  echo "source_folder is empty!"
  exit 1
fi

# Create commit
cp -r ../../output/${source_folder}/* .
git add .
git commit --allow-empty -m "${commit_message}" --no-gpg-sign

echo " "
echo -e "********************\nCommit created: ${commit_message}\n********************"
echo " "