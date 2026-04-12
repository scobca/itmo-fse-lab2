#!/bin/bash

username="${1:-user1}"
repository="${2:-.}"

git -C "$repository" config user.name "$username"
git -C "$repository" config user.email "${username}@mail.ru"

echo "User ${username} set as active"