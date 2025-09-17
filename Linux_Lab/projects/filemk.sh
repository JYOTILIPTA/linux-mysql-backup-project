#!/bin/bash

echo " how many file you want to create?"
read number

for (( i=1; i<=number; i++ ))

do 
   touch "file_$i.txt"
   echo " file_$i.txt created succesfully."
done

