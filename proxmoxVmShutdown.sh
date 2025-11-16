#!/bin/bash
#####################################
SERVERS="
xinfvirtstg01
xinfvirtstg02
xinfvirtstg03
xinfvirtstg04
xinfvirtstg05
xinfvirtstg06
xinfvirtstg07
xinfvirtstg08
xinfvirtstg09
xinfvirtstg10
xinfvirtstg11
xinfvirtstg12
xinfvirtstg13
xinfvirtstg14
xinfvirtstg15
xinfvirtstg16
xinfvirtstg17
xinfvirtstg18
xinfvirtstg19
xinfvirtstg20
xinfvirtstg21
xinfvirtstg22
xinfvirtstg23
xinfvirtstg24
xinfvirtstg25
xinfvirtstg26
xinfvirtstg27
xinfvirtstg28
xinfvirtstg29
xinfvirtstg30
xinfvirtstg31
xinfvirtstg32
xinfvirtstg33
xinfvirtstg35
xinfvirtstg37
xinfvirtstg39
"
#####################################
COMMAND="for vm in \$(qm list | egrep -v 'zinfpaasdevtools03bv|zinfpaaslb|VMID' | awk '{print \$1}'); do qm stop \$vm; done"

for server in $SERVERS; do
  echo "--- Connection to $server ---"
  ssh $server "$COMMAND"
  echo "--- Disconnection to $server ---"
  echo ""
done
#####################################
echo "All operations are finished"
