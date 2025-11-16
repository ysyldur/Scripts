#!/bin/sh
. /mcorp/script/fonctions/scripts_imon.sh
#----------------------------------------------------------------------------------------
LOGFILE=/tmp/degeneresence_fcgi_script.`date +%Y-%m-%d`.log
#----------------------------------------------------------------------------------------
TITLE_MONITOR="$2"
NOM_SERVEUR=`echo "$3" | sed 's/^.*Serveur=\([^,]*\),.*$/\1/p;d'`
NB_ERR=`echo "$3" | sed 's/^.*Nb502=\([^,]*\)'`
TIMESTAMP=`date +'%s'`
#----------------------------------------------------------------------------------------
(
        echo "-----------------------------------------------------------"
        echo "-----------------------------------------------------------"
        echo "-----------------------------------------------------------"
	date
	echo "Timestamp actuel : '$TIMESTAMP'"
        echo "-----------------------------------------------------------"
        while [ -n "$1" ]
        do
          echo "'$1'"
          shift
        done
        echo "-----------------------------------------------------------"

	#if [ "$TITLE_MONITOR" = "Degenerescence fcgi, calcul remontees 502" ]
        #then
		if [ -f /tmp/${NOM_SERVEUR}.NOK ]
		then
			echo "presence du fichier NOK"
			DATEFILE=`sed -n '1p' /tmp/${NOM_SERVEUR}.NOK`
			ECART=$[$TIMESTAMP - $DATEFILE]
			echo "timestamp fichier : '$DATEFILE'"
			echo "l'ecart est de :" ${ECART}
				if [ ${ECART} -lt 1800 ]
				then
					echo "bouge toi faut intervenir sur le serveur" ${NOM_SERVEUR}
					rm -f /tmp/${NOM_SERVEUR}.NOK
					mailx -s "degeneressence fcgi erreurs log" "exploit@lapin.net" < ${LOGFILE}
				else
					echo `date +'%s'` > /tmp/${NOM_SERVEUR}.NOK
					echo "le serveur" ${NOM_SERVEUR} "redemarre dans la deuxieme condition fichier NOK present"
        				echo "-----------------------------------------------------------"
					#echo -n ${NOM_SERVEUR} && ssh root@${NOM_SERVEUR} "/mcorp/script/init.d/fcgi stop ; sleep 3 ; /mcorp/script/init.d/fcgi start"
					echo -n ${NOM_SERVEUR} && ssh root@${NOM_SERVEUR} "curl 'http://127.0.0.2/apc_MeeticAffinityFront/apc_clear.php'"
				fi
            	else
			echo "creation du fichier NOK"
	    		echo `date +'%s'` > /tmp/${NOM_SERVEUR}.NOK
			echo "le serveur fautif est" ${NOM_SERVEUR}
        		echo "-----------------------------------------------------------"
	    		#env
	    		#export
	    		#declare
			#echo -n ${NOM_SERVEUR} && ssh root@${NOM_SERVEUR} "/mcorp/script/init.d/fcgi stop ; sleep 3 ; /mcorp/script/init.d/fcgi start"
			echo -n ${NOM_SERVEUR} && ssh root@${NOM_SERVEUR} "curl 'http://127.0.0.2/apc_MeeticAffinityFront/apc_clear.php'"
		fi

        #fi
        echo
) >> ${LOGFILE}

