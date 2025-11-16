#!/usr/bin/env bash
DIR="/home/pioupiou/Téléchargements"
KEY=""
HOST="https://metric.lapin.net"

if [ ! -d $DIR/dashboards ]; then
  mkdir -p $DIR/dashboards
fi

for dash in $(curl -k -H "Authorization: Bearer $KEY" $HOST/api/search\?query\=\& | jq -r '.[] | .uri'); do
  curl -k -H "Authorization: Bearer $KEY" $HOST/api/dashboards/$dash | sed 's/"id":[0-9]\+,/"id":null,/' | sed 's/\(.*\)}/\1,"overwrite": true}/' | jq . >${DIR}/dashboards/$(echo ${dash} | cut -d\" -f 4 | cut -d\/ -f2).json
done
