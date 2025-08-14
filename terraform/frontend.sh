#!/bin/bash

sudo apt update -y
sudo apt install -y docker.io
sudo systemctl enable docker
sudo systemctl start docker

echo "Pulling latest image..."
sudo docker pull sunny2147/frontend-image:latest

echo "Stopping existing container if any..."
sudo docker stop frontend-container 2>/dev/null || true

echo "Removing existing container if any..."
sudo docker rm frontend-container 2>/dev/null || true

echo "Running new container..."
sudo docker run -d -p 5000:5000 --name frontend-container sunny2147/frontend-image:latest

echo "Done! Frontend container running on port 5000."

