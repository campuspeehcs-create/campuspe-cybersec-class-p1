#!/bin/bash

greeting(){
	local name="$1"
	local upper_name="${name^^}"
	local name_length=${#name}
	echo "Hello, $upper_name! (Your Name has $name_length characters)"
}


echo "Script Initiated"
NAMES=("Dennis" "Manjunath" "Sneha" "Upendra")

for NAME in "${NAMES[@]}"; do
	greeting "$NAME"
done
