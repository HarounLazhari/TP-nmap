########################################################################

# avec cd /vagrant; sudo salt-call --local state.apply -l debug

apache2:
  pkg:
    - installed
  service.running:
    - enable: True
    - reload: True

openssl:
  pkg:
    - installed

ssl-cert:
  pkg:
    - installed
    
Enabling ssl, auth_digest for apache:
  cmd.run:
    - name: a2enmod ssl;a2enmod auth_digest; a2enmod headers; a2enmod rewrite

/etc/apache2/sites-available/serveur.conf:
  file.managed:
    - source: /vagrant/serveur.conf
    - user: root
    - group: root
    - mode: 644

Enabling sites:
  cmd.run:
    - name: a2ensite serveur

# Fichiers serveur web
/var/www/html/index.html:
  file.managed:
    - source: /vagrant/index.html
    - user: www-data
    - group: www-data
    - mode: 644
    - makedirs: True

/var/www/html/Wombat.jpg:
  file.managed:
    - source: /vagrant/Wombat.jpg
    - user: www-data
    - group: www-data
    - mode: 644
