#!/bin/bash  

###############################################################################################################
#                   Docker Installation
###############################################################################################################

# Update system packages
sudo apt update -y

# Install prerequisites
sudo apt install -y ca-certificates curl gnupg

# Add Docker's official GPG key:
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# Add the repository to Apt sources:
echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Update package list
sudo apt-get update -y

# Install Docker
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Start Docker service and enable it on boot
sudo systemctl start docker
sudo systemctl enable docker

# Wait for Docker daemon to be ready
sleep 10

# Run SonarQube container
sudo docker run -d -p 9000:9000 --name sonar-server sonarqube:latest

# Wait for SonarQube to fully initialize (usually takes 30-60 seconds)
echo "Waiting for SonarQube to initialize..."
sleep 60
