#!/bin/bash

for file in logfiles/log/*.log
do
	tar -czvf $file.tar $file
done
