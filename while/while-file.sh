#!/bin/bash
while [ -f /home/devops/bash/while/file1 ]
do
	echo "file exists"
	sleep 0.5
done
echo "the file is no longer exist"
