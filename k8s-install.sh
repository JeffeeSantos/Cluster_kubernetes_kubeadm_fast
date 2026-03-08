#!/bin/bash

apt-get update
apt-get install -y apt-transport-https ca-certificates curl gpg

mkdir -p /etc/apt/keyrings

curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.33/deb/Release.key \
| gpg --dearmor --batch --yes -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.33/deb/ /" \
> /etc/apt/sources.list.d/kubernetes.list

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y kubelet kubeadm kubectl -o Dpkg::Options::="--force-confold"

apt-mark hold kubelet kubeadm kubectl