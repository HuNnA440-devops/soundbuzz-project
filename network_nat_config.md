# 🌐 Configuration réseau : Serveur avec double interface (NAT via iptables)

## 🌟 Objectif

Configurer un serveur disposant de deux interfaces réseau :

- Une interface connectée à un réseau **public** (ex. `192.168.1.112`)
- Une interface connectée à un réseau **privé** (ex. `172.16.0.254`)

Ce serveur fera office de **routeur NAT**, permettant aux machines du réseau privé d'accéder à Internet via le réseau public.

---

## 👨‍💻 Configuration des adresses IP statiques (Debian 12 sans Netplan)

### 1. Identifier les interfaces réseau

```bash
ip a
```

Exemple : `enp0s3` pour le réseau public, `enp0s8` pour le réseau privé.

### 2. Modifier `/etc/network/interfaces`

```bash
sudo nano /etc/network/interfaces
```

Exemple de contenu :

```ini
# Interface publique
allow-hotplug enp0s3
iface enp0s3 inet static
    address 192.168.1.112
    netmask 255.255.255.0
    gateway 192.168.1.1
    dns-nameservers 8.8.8.8 1.1.1.1

# Interface privée
allow-hotplug enp0s8
iface enp0s8 inet static
    address 172.16.0.254
    netmask 255.255.255.0
```

Redémarrer le service réseau :

```bash
sudo systemctl restart networking
```

---

## 🔀 Activer le forwarding IP

Éditer `/etc/sysctl.conf` et décommenter ou ajouter la ligne suivante :

```bash
net.ipv4.ip_forward = 1
```

Appliquer la modification :

```bash
sudo sysctl -p
```

---

## 🔥 Configuration NAT avec iptables

```bash
sudo iptables -t nat -A POSTROUTING -s 172.16.0.0/24 -o enp0s3 -j MASQUERADE
```

### (Optionnel) Sauvegarder la règle de manière persistante

- Sur Debian :
  ```bash
  sudo apt install iptables-persistent
  sudo netfilter-persistent save
  ```

---

## ✅ Vérification de la configuration

### 1. Afficher les IP assignées

```bash
ip addr show
```

### 2. Vérifier le forwarding

```bash
cat /proc/sys/net/ipv4/ip_forward
```

**Résultat attendu :** `1`

### 3. Vérifier les règles iptables

```bash
sudo iptables -t nat -L -n -v
```

### 4. Tester depuis une machine du réseau privé

- Définir la **passerelle** par défaut sur `172.16.0.254`
- Pinger une adresse Internet publique :
  ```bash
  ping 8.8.8.8
  ```

---

## 🧱 Résumé

| Interface | Rôle          | IP            |
| --------- | ------------- | ------------- |
| `enp0s3`  | Réseau public | 192.168.1.112 |
| `enp0s8`  | Réseau privé  | 172.16.0.254  |

Le serveur agit comme une passerelle NAT pour le réseau privé.

---

## 🔐 Notes de sécurité

- Assurez-vous de restreindre l'accès SSH ou autres services en configurant un pare-feu adapté.
- Ne pas NATer les services internes non sécurisés vers l'extérieur sans précautions.

