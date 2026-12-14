#!/bin/bash

# permet au script bash de s arreter des qu une commande echoue
set -e

SERVER_IP="192.168.56.110"

# installer K3s en mode server 

curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --node-ip ${SERVER_IP} --write-kubeconfig-mode 644" sh -s -
echo "Waiting for K3s..."
until kubectl get nodes 2>/dev/null | grep -qw "Ready" ; do
	sleep 5
done

echo "Server ready!"