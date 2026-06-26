#!/bin/bash

echo "========== Updating System =========="
sudo apt update -y && sudo apt upgrade -y

echo "========== Installing Docker =========="
sudo apt install -y docker.io curl

sudo systemctl enable docker
sudo systemctl start docker

sudo usermod -aG docker $USER

echo "========== Installing kubectl =========="
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/

echo "========== Installing Kind =========="
curl -Lo kind https://kind.sigs.k8s.io/dl/latest/kind-linux-amd64
chmod +x kind
sudo mv kind /usr/local/bin/

echo "========== Applying Docker Group =========="
newgrp docker <<EOF

echo "========== Checking Versions =========="
docker --version
kubectl version --client
kind --version

echo "========== Creating Kind Cluster =========="
kind create cluster --name mycluster

echo "========== Cluster Nodes =========="
kubectl get nodes

EOF

echo "========== Installation Completed =========="
