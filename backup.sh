#!/usr/bin/env bash
#where backup will do
source_1="/home"
#where backup will saved
backup_2="/backup"
#the name of backup with date
backup_3="home_backup_$(date +%Y-%m-%d).tar.gz"
#check if backup file exest if not creat one
if [ ! -d "backup_2" ]; then
echo "Backup not found "
sudo mkdir -p $backup_2
fi
#do backup using tar
echo "Creating backup  "
sudo tar -czf "$backup_2/$backup_3" "$source_1"
#encraption
echo "Encrypting backup  "
openssl enc -aes-256-cbc -salt -in "$backup_2/$backup_3" -out "$backup_2/$backup_3.enc"
#delet backup that not encryptioned
rm"$backup_2/$backup_3"
#masage
echo "backup created and encrypted successfull at : $backup_2/$backup_3.enc"
echo "done :) "
