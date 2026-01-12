#!/bin/bash

########################################################

declare -A ip
ip[web0]=10.16.10.80
ip[web1]=10.16.10.81
ip[web2]=10.16.10.82
ip[web3]=10.16.10.83
ip[web4]=10.16.10.84
ip[dns]=10.16.10.2


cd $1
vagrant up
# On assure le DNS Virtualbox
sleep 3
vagrant ssh -c "sudo dhclient eth0" &2>/dev/null
# application de la configuration
vagrant ssh -c "sudo salt-call --local state.apply"

echo "Manually setting ip: ${ip[$1]}"
vagrant ssh -c "sudo ip a add ${ip[$1]}/12 dev eth1"

cd ..



