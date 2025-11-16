#!/bin/bash

display_help()
{
    echo "Usage: `basename $0` threshold"
    echo "treshold = margin before certificate expiration (seconds)"
    exit 1
}


if [[ $# != 1 ]]
then
    display_help
fi

threshold="$1"
this_date=`date +%s`

#cd '/config/ssl/ssl.crt'
cd '/config/filestore/files_d/Common_d/certificate_d/'

for f in *crt*
do
    this_cert_date_literal=`openssl x509 -in $f -noout -enddate |sed s/notAfter=//`
    this_cert_date=`date -d "$this_cert_date_literal" +%s`
    expires_when=$((($this_cert_date - $this_date) / 60 / 60 / 24))

    if [ $expires_when -eq $threshold ]
    then

        common_name_cert=$(openssl x509 -noout -subject -in $f |sed  's#subject=.*/##')
	CERT_PRETTY_NAME=`echo ${f} | sed -e 's/:Common://' -e 's/\.crt.*//'`
        CERT_INFO="${common_name_cert}=${CERT_PRETTY_NAME}=${expires_when};${CERT_INFO} "

    fi
done

if [ -n "$CERT_INFO" ]
  then
	echo -e "${CERT_INFO}"
  else
	echo "AllOK"
fi
