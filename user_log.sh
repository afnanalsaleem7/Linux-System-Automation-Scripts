#!/usr/bin/env bash
read -p "enter username :  " username
if [ -z "$username " ]; then
echo " !! Error: NO username "
exit 1
fi
output="/home/$username/ActivitiesLog.txt"
log="/var/log/auth.log"
if [ ! -f "$log" ]; then
echo " !! Error: log fill $log not found "
exit 2
fi
echo "find logs for user : $username  "
sudo grep -i -w "$username" "$log" > "output" 2>/dev/null
if [ -s "output" ]; then
echo "logs saved to $output"
else
echo "NO activity found for $username "
rm -f "$output"
fi
echo " Done :)"
