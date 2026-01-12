#!/bin/sh

for s in web0 web1 web2 web3 web4 dns client
do
    cd $s
    echo "Arrêt de la VM $s"
    vagrant destroy -f &
    rm -r .vagrant
#    sleep 2
    cd ..
    rm $s.log
done



