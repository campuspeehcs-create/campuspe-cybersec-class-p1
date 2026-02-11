#!/bin/bash

#./studentRegistration.sh -c "Cybersecurity"

#Enter Student Name
#Enter Email
#Emter Phone number

COURSE="Bash Scripting"

while getopts "c:h" opt; do
	case $opt in
		c) COURSE=$OPTARG ;;
		h) echo "Usage: $0 [-c course]"; exit 0 ;;
		*) echo "Invalid Option"; exit 1 ;;
	esac
done

echo  "=======Student Registration Syste========="
read -p "Enter Student name: " NAME
read -p "Enter Email: " EMAIL
read -p "Enter PHone: " PHONE


#Validate Name

if [ -z "$NAME" ]; then
	echo "Error: Name cannot be empty"
	exit 1
fi

#Validate Student Email
if [[ "$EMAIL" != *"@"*  ]]; then
	echo "Error: invalid email. Must contain $"
	exit 1
fi

#Generate Student ID
STUDENT_ID="STU-$(date +%Y%m)-$RANDOM"

#TitmeStamp
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

#Save to File
echo "$STUDENT_ID | $NAME | $EMAIL | $PHONE |  $COUR4SE | $TIMESTAMP" >> students.txt

#Display Student registration configmration
echo  ""
echo "==== Registration Successful ====="
echo "Student ID: $STUDENT_ID"
echo "Name: $NAME"
echo "EMAIL: $EMAIL"
echo "Phone: $PHONE"
echo "Course: $COURSE"
echo "Registered at: $TIMESTAMP"
echo "Record saved to Students.txt"





