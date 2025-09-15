#Classification question 2 of shell script
#!/bin/bash
read -p "Enter the no.of records: " rec

if ! [[ "$rec" =~ ^[0-9]+$ ]]
then
	echo "Enter valid no. of records"
	exit 1
fi
if (( "$rec" < 50000 ))
then
	echo "This is a lightweight batch"
	exit 1
else if (( 1000000 < "$rec" ))
 then
         echo "This is a high-volume batch"
         exit 1
else 
	echo "This is  a standard batch"
	exit 1
 fi
fi

