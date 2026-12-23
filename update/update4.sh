#!/bin/bash
release_file=/etc/os-release
output=/var/log/out.log
error=/var/log/error.log

if grep -q "Ubuntu" $release_file || grep -q "Debian" $release_file
then
        # this is ubuntu or debian distro
        sudo apt update >> $output 2>> $error
        sudo apt upgrade >> $output 2>> $error
	if [ $? -ne 0 ]
	then
		echo "an error occured please check $error file"
	fi

fi


if grep -q "Red Hat" $release_file
then
        # this is RedHat distro
        sudo dnf upgrade >> $output 2>> $error
	if [ $? -ne 0 ]
	then
		echo "an error occured please check $error file"
	fi

fi
