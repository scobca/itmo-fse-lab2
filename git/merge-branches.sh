#!/bin/bash

main_branch="${1:-main}"
feature_branch="${2:-feature}"
force="${3:-0}"

# Checkout to main branch
bash ../branch-checkout.sh "${main_branch}"

# Merge branches
if [[ "${force}" -eq 0 ]]; then

  if ! git merge "${feature_branch}" --no-commit; then
    echo "Merge conflict detected."
    echo "Please resolve conflicts in your IDE, then press Enter."
    read -r
  fi

else
  git merge "${feature_branch}" -s ours --no-commit
fi