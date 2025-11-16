#!/bin/bash

/var/lib/rancher/rke2/agent/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/2/fs/usr/local/bin/etcdctl \
--endpoints https://127.0.0.1:2379 \
--cacert /var/lib/rancher/rke2/server/tls/etcd/server-ca.crt \
--key /var/lib/rancher/rke2/server/tls/etcd/client.key \
--cert /var/lib/rancher/rke2/server/tls/etcd/client.crt \
$@
