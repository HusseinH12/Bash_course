#!/bin/bash
command="/usr/bin/vim"

if [ -f $command ]
then
	echo "the $command command exists and running it"
else
	echo "$command tool doesn't exist, installing it"
	sudo dnf install $command
fi
$command
