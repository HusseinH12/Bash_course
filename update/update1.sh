#!/bin/bash

if [ -d /etc/pacman.d ]
then
	# this is an Arch linux distro
	sudo pacman -Syu
fi

if [ -d /etc/apt ]
then
	# this is debian based distro
	sudo apt update -y
	sudp apt-dist upgrade -y
fi

if [ -d /etc/yum.repos.d ]
then
	# this is Red Hat based distro
	sudo dnf upgrade
fi 
