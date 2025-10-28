#!/bin/bash
<< comment
this is multi line comment anything written here will not be execute
comment
name="Prerna"
echo "Name is $name, Date is $(date)"
echo "Enter your name:"
read username
echo "Your name is $username"
echo "The argument is $0, $1"
