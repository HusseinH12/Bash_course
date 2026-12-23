#!/bin/bash
lines=$(ls -la $1 | wc -l)

if [ $# -ne 1 ]
then
	echo "usage: this script needs exactly one argument to run"
	echo "please, try again, with exactly one argument"
	exit 2
fi

echo "this directory container $(($lines-1)) lines"

