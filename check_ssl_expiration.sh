#!/bin/bash
#----------------------------------------------------
LIST="/home/pioupiou/Documents/list_certs"
EXCLUDE="zinf-dc03bv|zinf-dc04uv|.info6.lnkml.com|.friendscout24.com"
threshold=""
MAIL=0
VERB=0
DATE_TS=$(date +%s)
SENDER="<exploit@lapin.net>"
ADDR="<jira.change@lapin.onmicrosoft.com> <certssl@lapin.onmicrosoft.com> <y.falouss@lapin.net>"
#----------------------------------------------------
help()
{
    echo "Usage: `basename $0` [-t treshold] [-m] [-v]"
    echo "  -t treshold = margin before certificate expiration in days"
    echo "  -m for send email to ${ADDR}"
    echo "  -v verbose"
    exit 1
}


if [ "X$1" = "X" ]
then
    help
fi

while getopts "t:m v h" OPT; do
        case $OPT in
        t) threshold="$OPTARG" ;;
        m) MAIL=1 ;;
        v) VERB=1 ;;
        h) help ;;
        *) help ;;
        esac
done
#----------------------------------------------------
for SSL in $(cat ${LIST} | egrep -v "${EXCLUDE}" | cut -d';' -f1)
do
    # substitution du wildcard pour interroger une URL
    SSL_ORI=${SSL}
    echo "### ${SSL} ###"
    echo ${SSL} | fgrep '*.email'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/m1/')
    echo ${SSL} | fgrep '*.info'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/tk01/')
    echo ${SSL} | fgrep '*.ie.match.com'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/m/')
    echo ${SSL} | fgrep '*.lapin.net'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/k/')
    echo ${SSL} | fgrep '*.lapin.net'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/wallix/')
    echo ${SSL} | fgrep '*.lapin.net'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/remote/')
    echo ${SSL} | fgrep '*'
    [ $? = 0 ] && SSL=$(echo ${SSL} | sed 's/^\*/www/')
    echo "--- URI test: ${SSL} ---"

    # recuperation de la date d expiration et transformation en timestamp pour calculer le delta
    TARGET=$(fgrep ${SSL_ORI} ${LIST} | cut -d';' -f2)
    NAME_FILE=$(fgrep ${SSL_ORI} ${LIST} | cut -d';' -f3)
    EXP_CRT_DATE=$(echo | timeout 5s openssl s_client -showcerts -servername ${SSL} -connect ${SSL}:443 2>/dev/null | openssl x509 -noout -enddate | sed s/notAfter=//)
    [ "X${EXP_CRT_DATE}" = "X" ] && CERT_INFO="${SSL}=${SSL_ORI}=unable to load certificate. Location: ${TARGET} -- File: ${NAME_FILE} <br>${CERT_INFO} " && continue
    EXP_CRT_DATE_TS=$(date -d "${EXP_CRT_DATE}" +%s)
    EXP=$((($EXP_CRT_DATE_TS - $DATE_TS) / 60 / 60 / 24))
    [ ${VERB} = 1 ] && echo | timeout 5s openssl s_client -showcerts -servername ${SSL} -connect ${SSL}:443 2>/dev/null | openssl x509 -noout -issuer
    echo '\\\ J-' ${EXP} '--' ${EXP_CRT_DATE}'///'
    # trie des informations pour la remonter par mail CN, nombre de jour avant expiration
    if [ ${EXP} -eq ${threshold} ]
    then
        CN=$(echo | timeout 5s openssl s_client -showcerts -servername ${SSL} -connect ${SSL}:443 2>/dev/null | openssl x509 -noout -subject | sed  's#subject=.*/##;s/CN=//')

        if [ "X${CN}" != "X" ] && [ ${SSL_ORI} != ${CN} ]
        then
            WARN="!!! CN NOT MATCH ${CN} !!!"
            CERT_INFO="${SSL_ORI} in ${EXP} days ${WARN}. Location: ${TARGET} -- File: ${NAME_FILE} <br>${CERT_INFO} "
        else
            CERT_INFO="${SSL_ORI} in ${EXP} days. Location: ${TARGET} -- File: ${NAME_FILE} <br>${CERT_INFO} "
        fi
    fi
done

if [ -n "$CERT_INFO" ] && [ $MAIL -eq 1 ]
then
    for TO in ${ADDR};
    do
        (
        # Entete MAIL
        echo "From: ${SENDER}" ;
        echo "To: ${TO}" ;
        echo "Subject: Certificats a renouveler";
        echo 'MIME-Version: 1.0' ;
        echo 'Content-Type: text/html' ;
        echo 'Content-Disposition: inline';

        # corp
        echo -e "<HTML>\n<head>\n<meta http-equiv=\"Content-Type\" content=\"text/html; charset=utf-8\" >\n</meta>\n</head>\n<BODY>\n" ;
        (

        echo -e "Message: Futur Expiration Detected\n\n${CERT_INFO}\n\nDoc: https://kb.lapin.net/display/SRS/SRS+-+Certificat+SSL"

        ) | /bin/sed 's/$/<br>/g'
        ) | /usr/sbin/sendmail -t
    done
else
    [ -n "$CERT_INFO" ] && echo -e "\n\n*##* Message: Futur Expiration Detected *##*\n"${CERT_INFO} | sed 's/<br>/\n/g'
fi
