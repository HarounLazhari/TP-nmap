########################################################################

# avec cd /vagrant; sudo salt-call --local state.apply -l debug

# Réseau
##Configuration de la VM
eth1:
  network.managed:
    - enabled: True
    - type: eth
    - proto: none
    - ipaddr: 10.16.10.100
    - netmask: 12
    - dns:
      - 10.16.10.2

/etc/resolv.conf:
  file.managed:
    - source: /vagrant/resolv.conf
    - user: root
    - group: root
    - mode: 644