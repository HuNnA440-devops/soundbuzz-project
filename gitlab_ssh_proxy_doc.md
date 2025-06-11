# 🔐 Accès SSH à GitLab via un Proxy (HAProxy)

Ce document décrit la procédure de configuration d'un accès SSH à l'instance GitLab `gitlab.bakala.fr` via un serveur proxy configuré avec HAProxy.

---

## 🛠️ Configuration du Proxy (HAProxy)

Sur le serveur proxy, créer un **frontend** et un **backend** pour rediriger le trafic SSH entrant vers l'instance GitLab.

### `haproxy.cfg` (extrait)

```haproxy
frontend ssh-in
    bind *:2222
    mode tcp
    option tcplog
    acl whitelist_ssh src -f /etc/haproxy/whitelist.txt
    use_backend gitlab_ssh if whitelist_ssh

backend gitlab_ssh
    mode tcp
    server gitlab-host <ip_server_gitlab>:22 check
```

> Remplacez `<ip_server_gitlab>` par l'adresse IP réelle du serveur GitLab.

---

## 👤 Configuration côté client

Sur le poste client (Linux/macOS), créer un fichier de configuration SSH dédié.

### 📄 `~/.ssh/config.d/gitlab.bakala.fr.conf`

```ssh
Host gitlab.bakala.fr
    HostName gitlab.bakala.fr
    Port 2222
    User git
    IdentityFile ~/.ssh/id_ed25519
```

> 💡 Assurez-vous que le fichier `~/.ssh/id_ed25519` existe. Si ce n’est pas le cas, vous pouvez le générer avec :

```bash
ssh-keygen -t ed25519 -C "votre.email@exemple.com"
```

---

## ✅ Tester la connexion

Pour tester si la configuration fonctionne correctement :

```bash
ssh -T git@gitlab.bakala.fr
```

Si tout est correctement configuré, vous devriez voir :

```
Welcome to GitLab, @votre_utilisateur!
```
