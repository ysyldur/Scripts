#!/usr/bin/env bash

ADR_EMAIL="lapin-support@lapin.net"

mvs="xinfmvs01b xinfmvs02u minfmvs01b minfmvs02u minfmvs03b minfmvs04u ainfmvs01b ainfmvs02u"

usage() {
echo "
	Usage: $(basename ${0}) -r <server name> -s <instance> -a <etat> 

        -r: Nom du serveur    	--> Pour plusieurs serveurs mettre des guillemets  
        -s: Nom de l instance 	--> Pour plusieurs instances mettre des guillemets ## pour toutes les instances tapez 'all'
        -a: Etat désiré		--> 'off','on' ou 'auto'
"

      exit;
}

# récupérer les informations des options du script
while getopts r:s:a: champs; do
  case ${champs} in
    r)
      server=${OPTARG};
      ;;
    s)
      instance=${OPTARG};
      ;;
    a)
      etat=${OPTARG};
      ;;
    *)
      usage
      ;;
  esac
done


[ -z "${server}" -o -z "${instance}" -o -z "${etat}" ] && usage


confirmation() {
echo "
Merci de confirmer votre choix : 
----------------------------
serveur(s): $server
instance(s): $instance
etat: $etat 
----------------------------
(y/n) "
while read -s -n1 confirm ; do
case $confirm in
y* | Y*)        echo "Lancement du changement d'état"
                break
                ;;
n* | N*)        echo "Opération annulée"
		exit;
                ;;
*)              echo "Mauvaise réponse (Y ou N) . Veuillez recommencez!"
                ;;
        esac
done
}

appliquer() {
   if [ "$instance" == "all" ]; then
	inst=$(for i in ${mvs}; do for j in ${server} ; do ssh $i mvsctl -l |grep ${j} ; done ; done |awk '{print $1}' | sort -u)
   else 
	inst=${instance}
   fi
   #echo ${inst}
   if [ "x$CANCELED" != "x1" ];  then
        echo "Instances ${choix} sur ${server}: 
${inst} "
        for i in ${mvs} ; do
                for j in ${inst} ; do
                        for k in ${server} ; do
                        echo "serveur : "$k
                        ssh $i sudo mvsctl -s $j -r $k -a ${choice} ; done > /dev/null 2>&1
                done
        done
        echo "---------------------------------------------------------" 
        echo -e "${choix} sur ${server} des instances: 
${inst} " | mail -s "Modifications MVS" ${ADR_EMAIL}
  else
        CANCELED=0
  fi
}

etatn="0"

if [[ "x${etat}" == "xoff" ]] ; then 
	etatn="1"
else 
		if [[ "x${etat}" == "xon" ]] ; then 
			etatn="2"
		else 
			if [[ "x${etat}" == "xauto" ]] ; then 
			etatn="3"
			else etatn="0"
			fi
		fi
fi

case $etatn in

1) confirmation
   choice="off"
   choix="forcees en OFF"
   appliquer
   ;;
2) confirmation
   choice="on"
   choix="forcees en ON"
   appliquer
   ;;
3) confirmation
   choice="auto"
   choix="remises en auto"
############################################################################
   appliquer
   ;;
0) "Choix non permis. Recommencez"
   usage
   ;;
esac

status="$etat"

echo "---------------------------------------------------------"
echo "---------------------------------------------------------"
echo "Etat actuel ${server} "
echo "---------------------------------------------------------"
echo "---------------------------------------------------------"


for i in ${mvs} ; do
        echo $i ;
        for j in ${inst} ; do
                for k in ${server} ; do
                ssh $i mvsctl -l | grep -i $j |grep -i $k ; done
                done
        done

echo "---------------------------------------------------------"
echo "---------------------------------------------------------"

