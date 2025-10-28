#!/bin/bash
<<disclaimer
This is for infotainment purpose
disclaimer
function is_age(){
read -p  "Enter the age: " age
if [[ $age -gt 18 ]];
then
        echo "You are eligible for vote"
elif [[ $age -eq 18 ]];
then
        echo "You age is $age, You are eligible "
else
        echo "You are not eligible for vote"
fi
}
is_age
