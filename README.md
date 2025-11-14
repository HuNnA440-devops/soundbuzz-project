🟣 Soundbuzz – Plateforme de streaming audio haute disponibilité

Ce projet met en place une plateforme de streaming audio hautement disponible, automatisée avec Ansible, déployée sur un cluster Kubernetes, et entièrement supervisée avec Prometheus, Grafana et Centreon.

Il s’agit d’un projet DevOps complet intégrant :

Infrastructure automatisée

Cluster Kubernetes complet

Load balancing et reverse proxy

Monitoring avancé

Gestion du réseau

Déploiement d’un service audio (Icecast / Liquidsoap)

📘 Objectifs du projet

Créer une infrastructure proche d’un environnement de production

Automatiser l’installation et la configuration complète avec Ansible

Déployer un cluster Kubernetes from scratch

Intégrer une solution de streaming audio scalable

Mettre en place un monitoring complet

Implémenter un reverse proxy et une gestion réseau cohérente

🏗️ Architecture de l’infrastructure

L’infrastructure est constituée de plusieurs machines virtuelles, chacune avec un rôle bien défini.

My Computer
│
├── Router          → Passerelle réseau / NAT / accès Internet
├── centreon        → Supervision complète avec Centreon
├── haprooxy        → Reverse Proxy / Load Balancer
├── master          → Kubernetes Control Plane
├── k8s-node-1      → Kubernetes Worker Node #1
└── k8s-node-2      → Kubernetes Worker Node #2

🔍 Rôles détaillés
Machine	Rôle principal
Router	Routeur + NAT, point d’entrée/sortie du réseau
Centreon	Supervision centralisée : métriques, alerting
HAProxy	Load Balancing, reverse proxy pour les services exposés
Master	Nœud maître du cluster Kubernetes
k8s-node-1	Worker Node, exécution des workloads
k8s-node-2	Worker Node, exécution des workloads
🧱 Architecture technique
Déploiement automatisé via Ansible :

Gestion des paquets

Configuration réseau

Rôles spécialisés (kubernetes, base, ocserv, kvm…)

Templates Jinja2

Inventaires multi-machines

Kubernetes :

Installation via kubeadm

Master + 2 workers

Configuration automatique du cluster

Possibilité d'utiliser :

Deployments

Services

Autoscaling

Streaming Audio :

Icecast / Liquidsoap

Architecture adaptée pour gérer un nombre d’auditeurs variable

Possibilité de faire du relai ou du load-balancing

Monitoring :

Prometheus pour la collecte

Grafana pour les dashboards

Centreon pour la supervision globale

Exporters spécifiques pour Kubernetes/VM

📁 Structure du projet
playbook/
  base.yml              # Préparation des serveurs
  kubernetes.yml        # Installation du cluster K8s
  ocserv.yml            # (exemple de service supplémentaire)
  kvm.yml               # Installation et config KVM
  router.yml            # Config du routeur
  user.yml              # Gestion des utilisateurs
  soundbuzz.yml         # Streaming audio (Icecast/Liquidsoap)

roles/
  base/
  kubernetes/
  soundbuzz/
  kvm/
  ocserv/
  router/
  ...
inventories/
  server/
    hosts               # Inventaire principal
    host_vars/          # Variables par machine
ansible.cfg

🚀 Rejouer l’infrastructure
1. Configurer l’inventaire

Modifier inventories/server/hosts selon vos IP / VM.

2. Préparer l’environnement Ansible
ansible --version

3. Lancer les playbooks
ansible-playbook -i inventories/server/hosts playbook/base.yml
ansible-playbook -i inventories/server/hosts playbook/kubernetes.yml
ansible-playbook -i inventories/server/hosts playbook/soundbuzz.yml

📊 Monitoring & Observabilité

Prometheus : métrologie du cluster

Grafana : dashboards personnalisés

Centreon : supervision infrastructure & services

Alerting configurable

🔐 Sécurité

Ansible pour la gestion des utilisateurs / sudo / clés SSH

Reverse proxy HAProxy

Configuration adaptée au cluster Kubernetes

Services isolés et modulaires

🌟 Compétences démontrées

Ce projet montre la maîtrise de :

Ansible (rôles, templates, inventaires, automatisation complète)

Kubernetes (installation, configuration, cluster)

Linux & administration système

Réseau (router, HAProxy, NAT)

Monitoring (Prometheus, Grafana, Centreon)

Architecture cloud / on-prem

Organisation Git (main / develop)

Documentation professionnelle

📩 Contact

HuNnA440-devops
DevOps / Infra
📫 Ouvert aux opportunités d’emploi DevOps / SRE / Cloud

🎉 Conclusion

Ce projet démontre la capacité à :

concevoir une architecture cohérente

automatiser son déploiement

surveiller et maintenir une plateforme distribuée

respecter les bonnes pratiques DevOps

Il constitue une excellente base pour un environnement de production ou un laboratoire d’apprentissage avancé.
