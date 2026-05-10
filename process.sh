#!/bin/bash
#the code shows top 5 processes take mamory in username
#name of code is process.sh
#student: afnan alsaleem, ID:342218054
#---------------------------------------

#check if username exist
if [ -z "$1" ]; then
echo "Usage: $0 <username>"
exit 1
fi
username=$1

if ! id "$username" &>/dev/null; then
echo "!! Error: user '$username' not exist"
exit 1
fi 

echo "Top 5 processes for user: $username"
echo "-------------------"
#take the 5  process how had most memory in kernal and print the info
ps aux | grep "^$username" | sort -k 4 -r | head -n 5 | awk '{print $2, $11, $4}'

echo "-------------------"
echo "Done :)"
