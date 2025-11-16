#!/bin/bash
rm -f ~/scripts/res.txt
(
  for i in $(seq -w 1 2 49); do
    echo "++++++++++++++++"
    echo "mwebfront${i}b"
    LS=$(ssh mwebfront${i}b "ls /mcorp/script/cron/")
    if [ ${LS} -x Functions.sh ]; then
      echo "mwebfront${i}b ---- le fichier est PRESENT"
    else
      echo "mwebfront${i}b ---- PAS DE FICHIER"
    fi
  done
) >>~/scripts/res.txt

(
  for i in $(seq -w 2 2 50); do
    echo "++++++++++++++++"
    echo "mwebfront${i}u"
    LS=$(ssh mwebfront${i}u "ls /mcorp/script/cron/")
    if [ ${LS} -x uniFunctions.sh ]; then
      echo "mwebfront${i}u ---- le fichier est PRESENT"
    else
      echo "mwebfront${i}u ---- PAS DE FICHIER"
    fi
  done
) >>~/scripts/res.txt
