#!/usr/bin/expect -f

set mdp "xxxxxxx09"
#set phrase "3"

#spawn ssh -t user@wallix.lapin.net user@zinfbast05bv
spawn ~/repoGit/wallix-wrappers/wmasterconnection user

expect "user's password:"
send "$mdp\r"

#expect "Enter a passcode"
#send "$phrase\r";

interact
