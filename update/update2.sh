#!/bin/bash
release_file=/etc/os-release

if grep -q "Ubuntu" $release_file || grep -q "Debian" $release_file 
then
	# this is ubuntu or debian distro
	sudo apt update
	sudo apt upgrade
fi


if grep -q "Red Hat" $release_file
then
	# this is RedHat distro
	sudo dnf upgrade
fi

