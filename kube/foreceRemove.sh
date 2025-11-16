#!/bin/bash

ETCD_CMD="sudo /var/lib/rancher/rke2/bin/etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/var/lib/rancher/rke2/server/tls/etcd/server-ca.crt --cert=/var/lib/rancher/rke2/server/tls/etcd/server-client.crt --key=/var/lib/rancher/rke2/server/tls/etcd/server-client.key"
export ETCDCTL_API=3

# registry is kube stokage
PREFIX="/registry"
NAMESPACE="longhorn-system"

echo "--- Clés qui seront supprimées de ETCD ---"
$ETCD_CMD get $PREFIX --prefix --keys-only | grep $NAMESPACE
echo "-------------------------------------------"
echo ""
read -p "Appuyez sur Entrée pour continuer et supprimer ces clés, ou CTRL+C pour annuler."

echo "Suppression des clés..."
$ETCD_CMD get $PREFIX --prefix --keys-only | grep $NAMESPACE | xargs -n 1 $ETCD_CMD del
