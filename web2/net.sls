########################################################################

# Réseau
##Configuration de la VM
eth1:
  network.managed:
    - enabled: True
    - type: eth
    - proto: none
    - ipaddr: 10.16.10.82
    - netmask: 12


