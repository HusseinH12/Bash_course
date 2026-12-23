#!/bin/bash

lin_srv=("docker" "httpd" "sshd")
for x in "${lin_srv[@]}"; do
  sudo systemctl restart $x
  if [ $? -ne 0 ]; then
    sudo dnf install $x -y
    fi
done
