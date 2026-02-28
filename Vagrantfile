Vagrant.configure("2") do |config| # La version de l'API Vagrant
  config.vm.box = "ubuntu/focal64" # Box de base  utilisé
  config.vm.hostname = "srv-web" # hostname de la machine virtuelle
  config.vm.network "private_network", ip: "192.168.56.10" # IP privée
  config.vm.synced_folder ".", "/vagrant/app_test"# Dossier synchronisé
  config.vm.synced_folder "scripts", "/vagrant"
    

  config.vm.provider "virtualbox" do |vb| # Configuration de ressources
    vb.memory = 2048
    vb.cpus = 2
    vb.name = "srv-web"
  end
  config.vm.provision "shell", path: "install_tomcat_java.sh"
end

