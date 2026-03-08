#!/bin/bash

# disable swap
swapoff -a
sed -i '/ swap / s/^/#/' /etc/fstab

# kernel modules
cat <<EOF | tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

modprobe overlay
modprobe br_netfilter

# sysctl params
cat <<EOF | tee /etc/sysctl.d/k8s.conf
net.ipv4.ip_forward = 1
net.bridge.bridge-nf-call-iptables = 1
net.bridge.bridge-nf-call-ip6tables = 1
EOF

sysctl --system

# kubelet node ip fix (Vagrant private network)
NODE_IP=$(hostname -I | awk '{print $2}')

echo "Detected node IP: $NODE_IP"

cat <<EOF | tee /etc/default/kubelet
KUBELET_EXTRA_ARGS=--node-ip=$NODE_IP
EOF