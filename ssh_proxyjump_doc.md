# 🔐 Configuration SSH avec `ProxyJump` via `/etc/ssh/ssh_config.d/`

## 🌟 Objectif

Configurer l'accès SSH à un serveur Centreon situé sur un réseau privé via un routeur SSH intermédiaire (`ProxyJump`) en utilisant des fichiers de configuration situés dans `/etc/ssh/ssh_config.d/`.

---

## 📂 Arborescence des fichiers

```bash
/etc/ssh/ssh_config.d/
├— routeur.conf
└— centreon.conf
```

---

## 📝 Contenu des fichiers

### `/etc/ssh/ssh_config.d/routeur.conf`

```ssh
Host routeur
    HostName <routeur_ip_address>
    ForwardAgent yes
    User user
```

🔀 **Remplacez** `<routeur_ip_address>` par l'adresse IP publique de votre routeur (ex. `203.0.113.1`).

---

### `/etc/ssh/ssh_config.d/centreon.conf`

```ssh
Host centreon
    HostName <Ip_server_on_private_network>
    Port 22
    ProxyJump routeur
```

🔀 **Remplacez** `<Ip_server_on_private_network>` par l'adresse IP privée du serveur Centreon (ex. `192.168.1.10`).

---

## ⚙️ Procédure d'installation

### 1. 🧑‍💻 Se connecter en tant que superutilisateur

```bash
sudo -i
```

### 2. 📁 Créer les fichiers de configuration

```bash
touch /etc/ssh/ssh_config.d/routeur.conf
touch /etc/ssh/ssh_config.d/centreon.conf
```

### 3. ✍️ Éditer les fichiers avec votre éditeur préféré

```bash
nano /etc/ssh/ssh_config.d/routeur.conf
```

➡️ Ajouter le contenu suivant (adapter l'adresse IP et l’utilisateur) :

```ssh
Host routeur
    HostName 203.0.113.1
    ForwardAgent yes
    User user
```

```bash
nano /etc/ssh/ssh_config.d/centreon.conf
```

➡️ Ajouter le contenu suivant :

```ssh
Host centreon
    HostName 192.168.1.10
    Port 22
    ProxyJump routeur
```

### 4. ✅ Vérifier les permissions

```bash
chmod 644 /etc/ssh/ssh_config.d/*.conf
```

### 5. 🔎 Tester la connexion SSH

```bash
ssh centreon
```

Le système établira d'abord une connexion au `routeur`, puis passera automatiquement au serveur `centreon`.

---

## 🧪 Dépannage

- Vérifiez que vous avez accès au `routeur` via SSH :

  ```bash
  ssh routeur
  ```

- Assurez-vous que le serveur Centreon est joignable **depuis le routeur**, pas depuis votre machine locale.

- En cas de doute, ajoutez l’option `-v` à la commande SSH pour plus de détails :

  ```bash
  ssh -v centreon
  ```

---

## 🔐 Notes de sécurité

- **ForwardAgent** permet de transférer votre agent SSH (clé) via le routeur. Assurez-vous que le routeur est sécurisé.
- Ne mettez jamais vos identifiants dans ces fichiers ; utilisez une authentification par clé SSH.

---

## ✅ Exemple final

Connexion simplifiée au serveur Centreon depuis n’importe quel terminal :

```bash
ssh centreon
```

