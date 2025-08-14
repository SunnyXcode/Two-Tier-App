#!/bin/bash

# Update system
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Docker
sudo apt-get install -y docker.io
sudo systemctl enable docker
sudo systemctl start docker

# Pull MySQL 5.7
sudo docker pull mysql:5.7

# Check if container exists
if [ ! "$(sudo docker ps -a | grep mysql-db)" ]; then
    sudo docker run -d \
      --name mysql-db \
      -e MYSQL_ROOT_PASSWORD=rootpassword \
      -e MYSQL_DATABASE=app_db \
      -e MYSQL_USER=user \
      -e MYSQL_PASSWORD=userpass \
      -p 3306:3306 \
      --restart unless-stopped \
      mysql:5.7
else
    echo "MySQL container already exists. Starting it..."
    sudo docker start mysql-db
fi

