#!/bin/bash
<<comment
Deploy Django app and handle errors
comment

#Function to clone the django app repository
code_clone(){
	echo "cloning the repository......"
	git clone https://github.com/bhattprerna/django-notes-app.git
}
install_requirements(){
	echo "Dependencies installing......"
	sudo apt-get install docker nginx -y docker-compose 
}
required_restart(){
	sudo chown "$USER" /var/run/docker.sock
	#sudo systemctl  enable docker
	#sudo systemctl enable nginx
	#sudo systemctl restart docker
}
deploy(){
	docker build -t notes-app .
	docker-compose up -d
}
echo "-------------------Deployment started-----------------"
if ! code_clone;then
	echo "The code directory already exists"
	cd django-notes-app
fi
if ! install_requirements; then
	echo "Installation failed"
	exit 1
fi
if ! required_restart;then
	echo "System fault identified "
	exit 1
fi 
if ! deploy; then
	echo "Deployment failed, mailing admin"
	# sendmail
	exit 1
fi
echo "----------Deployment done---------------"
