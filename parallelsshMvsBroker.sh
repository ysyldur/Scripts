#!/bin/bash
#servers="xmidbroker01b xmidbroker02u xmidbroker03b xmidbroker04u xmidbroker05b xmidbroker06u"
#local servers="xmidbroker01b xmidbroker02u"
XINFVIP=$(cat xinfmvs_vip)
MINF12VIP=$(cat minfmvs12_vip)
MINF34VIP=$(cat minfmvs34_vip)
AINFVIP=$(cat ainfmvs_vip)
SSH_OPT="-o PasswordAuthentication=no -o StrictHostKeyChecking=no"

#---------------------------------------------------

xinfmvs01b_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u 
do
    ssh ${SSH_OPT} xinfmvs01b "mvsctl -r $SRV -s $instance -a off"
done
}

xinfmvs02u_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} xinfmvs02u "mvsctl -r $SRV -s $instance -a off"
done
}

minfmvs01b_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u 
do
    ssh ${SSH_OPT} minfmvs01b "mvsctl -r $SRV -s $instance -a off"
done
}

minfmvs02u_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs02u "mvsctl -r $SRV -s $instance -a off"
done
}

minfmvs03b_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs03b "mvsctl -r $SRV -s $instance -a off"
done
}

minfmvs04u_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs04u "mvsctl -r $SRV -s $instance -a off"
done
}

ainfmvs01b_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} ainfmvs01b "mvsctl -r $SRV -s $instance -a off"
done
}

ainfmvs02u_off() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} ainfmvs02u "mvsctl -r $SRV -s $instance -a off"
done
}

#-------------------------------------------------------------------------
xinfmvs01b_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} xinfmvs01b "mvsctl -r $SRV -s $instance -a auto"
done
}

xinfmvs02u_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} xinfmvs02u "mvsctl -r $SRV -s $instance -a auto"
done
}

minfmvs01b_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs01b "mvsctl -r $SRV -s $instance -a auto"
done
}

minfmvs02u_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs02u "mvsctl -r $SRV -s $instance -a auto"
done
}

minfmvs03b_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs03b "mvsctl -r $SRV -s $instance -a auto"
done
}

minfmvs04u_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} minfmvs04u "mvsctl -r $SRV -s $instance -a auto"
done
}

ainfmvs01b_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} ainfmvs01b "mvsctl -r $SRV -s $instance -a auto"
done
}

ainfmvs02u_auto() {
instance=$1
for SRV in xmidbroker01b xmidbroker02u
do
    ssh ${SSH_OPT} ainfmvs02u "mvsctl -r $SRV -s $instance -a auto"
done
}

export -f xinfmvs01b_off
export -f xinfmvs02u_off
export -f minfmvs01b_off 
export -f minfmvs02u_off 
export -f minfmvs03b_off
export -f minfmvs04u_off
export -f ainfmvs01b_off
export -f ainfmvs02u_off

export -f xinfmvs01b_auto
export -f xinfmvs02u_auto
export -f minfmvs01b_auto
export -f minfmvs02u_auto
export -f minfmvs03b_auto
export -f minfmvs04u_auto
export -f ainfmvs01b_auto
export -f ainfmvs02u_auto

if [ "$1" = "off" ]
then
	parallel --will-cite --max-procs 8 xinfmvs01b_off ::: $XINFVIP
	parallel --will-cite --max-procs 8 xinfmvs02u_off ::: $XINFVIP
	parallel --will-cite --max-procs 8 minfmvs01b_off ::: $MINF12VIP
	parallel --will-cite --max-procs 8 minfmvs02u_off ::: $MINF12VIP
        parallel --will-cite --max-procs 8 ainfmvs01b_off ::: $AINFVIP
        parallel --will-cite --max-procs 8 ainfmvs02u_off ::: $AINFVIP
        parallel --will-cite --max-procs 8 minfmvs03b_off ::: $MINF34VIP
        parallel --will-cite --max-procs 8 minfmvs04u_off ::: $MINF34VIP
else
        parallel --will-cite --max-procs 8 xinfmvs01b_auto ::: $XINFVIP
        parallel --will-cite --max-procs 8 xinfmvs02u_auto ::: $XINFVIP
        parallel --will-cite --max-procs 8 minfmvs01b_auto ::: $MINF12VIP
        parallel --will-cite --max-procs 8 minfmvs02u_auto ::: $MINF12VIP
        parallel --will-cite --max-procs 8 ainfmvs01b_auto ::: $AINFVIP
        parallel --will-cite --max-procs 8 ainfmvs02u_auto ::: $AINFVIP
        parallel --will-cite --max-procs 8 minfmvs03b_auto ::: $MINF34VIP
        parallel --will-cite --max-procs 8 minfmvs04u_auto ::: $MINF34VIP
fi
