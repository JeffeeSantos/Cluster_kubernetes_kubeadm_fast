# Kubernetes Cluster with kubeadm + Vagrant

Version: **v1.1.0**

This project provisions a **multi-node Kubernetes cluster locally using Vagrant and VirtualBox**, fully automated with **kubeadm**.

The cluster is composed of:

* **1 Control Plane (Master)**
* **2 Worker Nodes**
* **Container Runtime: containerd**
* **CNI: Flannel**

All nodes are provisioned automatically using shell scripts and are ready for Kubernetes workloads after running `vagrant up`.

This project is designed as a **learning and lab environment for Kubernetes and DevOps practices**.

---

# Architecture

Cluster topology:

```
                +--------------------+
                |     master-1       |
                |  Control Plane     |
                |  192.168.56.101    |
                +---------+----------+
                          |
          -------------------------------
          |                             |
+-------------------+        +-------------------+
|     worker-1      |        |     worker-2      |
|  192.168.56.102   |        |  192.168.56.103   |
|  Kubernetes Node  |        |  Kubernetes Node  |
+-------------------+        +-------------------+
```

Pod network (Flannel):

```
10.244.0.0/16
```

---

# Technologies Used

* **Kubernetes**
* **kubeadm**
* **containerd**
* **Flannel CNI**
* **Vagrant**
* **VirtualBox**
* **Bash scripting**

---

# Project Structure

```
.
├── Vagrantfile
├── common.sh
├── containerd.sh
├── k8s-install.sh
├── master.sh
├── worker.sh
└── README.md
```

### Scripts

| Script         | Purpose                                                |
| -------------- | ------------------------------------------------------ |
| common.sh      | Kernel modules, networking configuration, swap disable |
| containerd.sh  | Installs and configures containerd runtime             |
| k8s-install.sh | Installs kubelet, kubeadm and kubectl                  |
| master.sh      | Initializes the Kubernetes control plane               |
| worker.sh      | Waits for join command and adds worker to cluster      |

---

# Requirements

Before running the project you must install:

* **Vagrant**
* **VirtualBox**
* **Git**

Ubuntu/Debian example:

```bash
sudo apt install vagrant virtualbox git
```

---

# How to Run the Cluster

Clone the repository:

```bash
git clone https://github.com/your-username/kubernetes-kubeadm-lab.git
cd kubernetes-kubeadm-lab
```

Start the cluster:

```bash
vagrant up
```

Provisioning will automatically:

* configure OS networking
* install containerd
* install Kubernetes components
* initialize the control plane
* deploy Flannel
* join worker nodes

---

# Access the Cluster

Connect to the control plane:

```bash
vagrant ssh master-1
```

Check nodes:

```bash
kubectl get nodes
```

Example output:

```
NAME       STATUS   ROLES           VERSION
master-1   Ready    control-plane   v1.33.x
worker-1   Ready    <none>          v1.33.x
worker-2   Ready    <none>          v1.33.x
```

---

# Deploy a Test Application

Example deployment:

```bash
kubectl create deployment nginx --image=nginx
kubectl scale deployment nginx --replicas=2
```

Check pods:

```bash
kubectl get pods -o wide
```

---

# Useful Commands

Check cluster resources:

```
kubectl get nodes
kubectl get pods -A
kubectl get svc
```

Describe resources:

```
kubectl describe pod <pod-name>
```

View logs:

```
kubectl logs <pod-name>
```

Delete resources:

```
kubectl delete pod <pod-name>
```

---

# Networking

CNI used:

**Flannel**

Pod network:

```
10.244.0.0/16
```

Pods communicate between nodes using the overlay network provided by Flannel.

---

# Improvements Introduced in v1.1.0

* Fixed kubelet node IP detection
* Automated worker join process
* Added containerd configuration with systemd cgroup
* Improved provisioning scripts
* Stable Kubernetes cluster deployment

---

# Roadmap (v2.0.0)

Future improvements planned:

* Install **Calico CNI**
* Add **Metrics Server**
* Deploy **Kubernetes Dashboard**
* Add **Helm support**
* Implement **Ingress Controller (NGINX)**
* Improve cluster observability

---

# Learning Goals

This project helps practice:

* Kubernetes cluster bootstrap
* kubeadm architecture
* container runtimes
* networking (CNI)
* multi-node cluster management
* DevOps automation

---

# License

MIT License

---

# Author

Jefferson
DevOps & Cloud Enthusiast
