#!/bin/bash
create_directory(){
	mkdir demo
}
if ! create_directory; then
	echo "This code is being excited as the directory already exists"
	exit 1
fi
echo "This should not work because the code is interrupted"
