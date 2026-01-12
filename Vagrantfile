# -*- coding: utf-8 -*-
# -*- mode: ruby -*-
# vi: set ft=ruby :

# Vagrantfile API/syntax version. Don't touch unless you know what you're doing!
VAGRANTFILE_API_VERSION = "2"

Vagrant.configure(VAGRANTFILE_API_VERSION) do |config|

##### Vos Configurations
  config.vm.box = "fsi-tp"
  # Ajout d'une interface réseau (privée)
  config.vm.network "private_network", ip:"0.0.0.0", auto_config: false, virtualbox__intnet: "NUAGE" 

  
  ##### NE PAS MODIFIER CETTE PARTIE
  config.vm.hostname = File.basename(Dir.getwd)+".nuage"

  ### Dossiers partagés
  config.vm.synced_folder File.dirname(__FILE__), "/vagrant", owner: "vagrant"

  config.vm.provider "virtualbox" do |vb|
    # Commenter pour s'exécuter sans GUI
    #    vb.gui = true
    vb.linked_clone = true
    vb.customize ["modifyvm", :id, "--memory", "512", "--natdnshostresolver1", "on"]
  end

end

