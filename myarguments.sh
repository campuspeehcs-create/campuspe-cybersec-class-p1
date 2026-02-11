#!/bin/bash
#usage: ./myarguments.sh John 25

echo "Script name:$0"
echo "First arg:$1"
echo "Second arg:$2"
echo "Total Arg:$#"

if [ $# -lt 2 ]; then
	echo "Usage $0 <name> <age>"
	exit 1
fi

echo "Hello $1 You are $2 years Old."
