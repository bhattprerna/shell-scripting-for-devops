#!/bin/bash
<<comment
to deploy aws cli
comment
install_cli(){
	curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
	unzip awscliv2.zip
	sudo ./aws/install
}
if ! install_cli;then
	echo "It is already installed"
fi


