#!/bin/bash

# Jenkins Installation Script for Ubuntu/Debian
# Author: Prasad Khade (Auto-Setup)

echo "------ Updating system ------"
sudo apt update -y && sudo apt upgrade -y

echo "------ Installing Java (OpenJDK 17) ------"
sudo apt install -y fontconfig openjdk-17-jre
java -version

echo "------ Adding Jenkins Repository Key ------"
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo "------ Adding Jenkins Repository ------"
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/ | \
  sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "------ Installing Jenkins ------"
sudo apt update -y
sudo apt install -y jenkins

echo "------ Starting Jenkins Service ------"
sudo systemctl start jenkins
sudo systemctl enable jenkins

echo "------ Checking Jenkins Status ------"
systemctl status jenkins --no-pager

echo "------ Opening Port 8080 (if UFW is enabled) ------"
sudo ufw allow 8080 || true

echo "------ Jenkins Installed Successfully ------"
echo "Access Jenkins at: http://<your_server_ip>:8080"

echo "------ Fetching Initial Admin Password ------"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
