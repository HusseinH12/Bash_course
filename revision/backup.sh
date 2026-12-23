#!/bin/bash

# check exactly if the user entered two arguments
if [ $# -ne 2 ]
then
	echo "usage: this script needs (source directory) and (target directory)"
	echo "please, try again using only 2 arguments"
	exit 1
fi

#check rsync tool exists
which rsync
if [ $? -ne 0 ]
then
	echo "this script needs rsync to be installed, install it and try again"
	exit 2
fi

#check the time synatax as a varibale to help us on knowing time of backup YYY/MM/DD
backup_date=$(date +%F)
rsync_options="-avb --backup-dir $2/$backup_date --delete --dry-run"
$(which rsync) $rsync_options $1 $2/current >> backup_$backup_date.log
