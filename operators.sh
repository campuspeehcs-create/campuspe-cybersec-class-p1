#!/bin/bash
#A=10
#B=3

#Usering $(( )) For Arithmatics

#echo "addition $((A + B))" #13
#echo "Subtraction $((A - B))" #7

#((A++))
#((B--))

#Comparison
#-eq  	 =, ==
#-ne	!=
#-gt     >
#-ge	>=
#-lt	<
#-le	<=
#-z
#-n

#&&
#||
#!


read -p "Enter a Number: " NUM

if [ $NUM -gt 0  ]; then
	echo $NUM is positive
elif [ $NUM -lt 0 ]; then
	echo $NUM is negative
else
	echo "The number is Zero"
fi
