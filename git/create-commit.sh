#!/bin/bash
set -e

commit_message="${1:-default_commit_message}"
source_folder="${2:-}"

if [[ -z "$source_folder" ]]; then
  echo "source_folder is empty!"
  exit 1
fi

cp -r "../../output/${source_folder}"/* .
git add .

if git commit --allow-empty -m "${commit_message}" --no-gpg-sign; then
  echo " "
  echo -e "********************\nCommit created: ${commit_message}\n********************"
  echo " "
else
  echo " "
  echo -e "********************\nCommit aborted: ${commit_message}\n********************"
  echo " "
  exit 1
fi