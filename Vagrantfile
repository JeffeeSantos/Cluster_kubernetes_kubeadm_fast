Vagrant.configure("2") do |config|

  config.vm.box = "ubuntu/jammy64"

  # MASTER NODE
  config.vm.define "master-1" do |master|
    master.vm.hostname = "master-1"

    master.vm.network "private_network", ip: "192.168.56.101"

    master.vm.provision "shell", path: "common.sh"
    master.vm.provision "shell", path: "containerd.sh"
    master.vm.provision "shell", path: "k8s-install.sh"
    master.vm.provision "shell", path: "master.sh"

    master.vm.provider "virtualbox" do |vb|
      vb.name = "k8s-master"
      vb.cpus = 2
      vb.memory = 2048
    end
  end

  # WORKER 1
  config.vm.define "worker-1" do |worker|
    worker.vm.hostname = "worker-1"

    worker.vm.network "private_network", ip: "192.168.56.102"

    worker.vm.provision "shell", path: "common.sh"
    worker.vm.provision "shell", path: "containerd.sh"
    worker.vm.provision "shell", path: "k8s-install.sh"
    worker.vm.provision "shell", path: "worker.sh"

    worker.vm.provider "virtualbox" do |vb|
      vb.name = "k8s-worker-1"
      vb.cpus = 1
      vb.memory = 2048
    end
  end

  # WORKER 2
  config.vm.define "worker-2" do |worker|
    worker.vm.hostname = "worker-2"

    worker.vm.network "private_network", ip: "192.168.56.103"

    worker.vm.provision "shell", path: "common.sh"
    worker.vm.provision "shell", path: "containerd.sh"
    worker.vm.provision "shell", path: "k8s-install.sh"
    worker.vm.provision "shell", path: "worker.sh"

    worker.vm.provider "virtualbox" do |vb|
      vb.name = "k8s-worker-2"
      vb.cpus = 1
      vb.memory = 2048
    end
  end

end