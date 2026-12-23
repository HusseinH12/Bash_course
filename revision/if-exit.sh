#!/bin/bash

pkg=moukajbvkad
sudo dnf install $pkg -y
if [ $? -eq 0 ]; then
	echo "the tool is installed and ready to run"
	echo "running it"
	$pkg
else
	echo "this tool deson't exist or you miss type it"
fi

