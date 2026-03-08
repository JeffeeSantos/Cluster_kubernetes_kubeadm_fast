#!/bin/bash

set -e

# aguarda comando de join
while [ ! -f /vagrant/join-command.sh ]; do
    echo "waiting for join-command.sh"
    sleep 5
done

# garantir serviços ativos
systemctl daemon-reexec
systemctl restart containerd
systemctl restart kubelet

# executar join
bash /vagrant/join-command.sh