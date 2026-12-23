#!/bin/bash
pkg=vim

if command -v $pkg
then
	echo "$pkg exist, running it"
else
	echo "$pkg not exist, installing it and running"
	sudo dnf install $pkg
fi
$pkg sc.sh
