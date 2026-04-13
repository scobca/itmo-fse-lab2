#!/bin/bash
set -e

# Set this param to 1 if you wanna skip merge conflicts, set 0 if you wanna resolve it manually
force=${1:-1}


# Commit r1
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1" 1
bash ../create-commit.sh "r1" "commit1"

#Commit r2
bash ../set-user.sh "User1"
bash ../branch-checkout.sh "branch2" 1
bash ../create-commit.sh "r2" "commit2"

#Commit r3
bash ../branch-checkout.sh "branch3" 1
bash ../create-commit.sh "r3" "commit3"

#Commits r4-r5
bash ../branch-checkout.sh "branch2"
bash ../create-commit.sh "r4" "commit4"
bash ../create-commit.sh "r5" "commit5"

#Commits r6-r7
bash ../branch-checkout.sh "main"
bash ../create-commit.sh "r6" "commit6"
bash ../create-commit.sh "r7" "commit7"

#Commit r8
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1"
bash ../create-commit.sh "r8" "commit8"

#Commits r9
bash ../set-user.sh "User1"
bash ../branch-checkout.sh "main"
bash ../create-commit.sh "r9" "commit9"

#Commit r10
bash ../branch-checkout.sh "branch3"
bash ../create-commit.sh "r10" "commit10"

#Commit r11
bash ../branch-checkout.sh "main"
bash ../create-commit.sh "r11" "commit11"

#Commits r12-r13
bash ../branch-checkout.sh "branch4" 1
bash ../create-commit.sh "r12" "commit12"
bash ../create-commit.sh "r13" "commit13"

#Commit r14
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1"
bash ../create-commit.sh "r14" "commit14"

#Commit r15
bash ../set-user.sh "User1"
bash ../branch-checkout.sh "main"
bash ../create-commit.sh "r15" "commit15"

#Commits r16
bash ../branch-checkout.sh "branch3"
bash ../create-commit.sh "r16" "commit16"

#Commit r17
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1"
bash ../create-commit.sh "r17" "commit17"

#Commit r18
bash ../set-user.sh "User1"
bash ../branch-checkout.sh "branch3"
bash ../create-commit.sh "r18" "commit18"

#Commit r19
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1"
bash ../create-commit.sh "r19" "commit19"

#Commit r20
bash ../set-user.sh "User1"
bash ../branch-checkout.sh "main"
bash ../create-commit.sh "r20" "commit20"

#Commit r21
bash ../set-user.sh "User2"
bash ../branch-checkout.sh "branch1"
bash ../create-commit.sh "r21" "commit21"

#Merge & commit r22
bash ../set-user.sh "User1"
bash ../merge-branches.sh "branch4" "branch1" "${force}"
bash ../create-commit.sh "r22" "commit22"

#Merge & commit r23
bash ../merge-branches.sh "branch2" "branch4" "${force}"
bash ../create-commit.sh "r23" "commit23"

#Merge & commit r24
bash ../merge-branches.sh "branch3" "branch2" "${force}"
bash ../create-commit.sh "r24" "commit24"

#Merge & commit r25
bash ../merge-branches.sh "main" "branch3" "${force}"
bash ../create-commit.sh "r25" "commit25"

echo " "
echo -e "********************\nAll commits are created!\n********************"
echo " "

git log --graph --decorate --all