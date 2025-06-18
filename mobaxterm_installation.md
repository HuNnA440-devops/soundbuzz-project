# Documentation d'installation de MobaXterm sous Windows

## ✨ Présentation de MobaXterm

MobaXterm est un logiciel tout-en-un qui fournit un terminal avancé pour Windows, avec prise en charge intégrée de nombreux protocoles de connexion à distance (SSH, RDP, VNC, X11, etc.) ainsi que d'outils Unix. Il est particulièrement utilisé par les administrateurs systèmes et les développeurs.

---

## ✅ Prérequis

- Windows 7, 8, 10, 11 (32-bit ou 64-bit)
- Accès administrateur (optionnel mais recommandé)
- Connexion Internet (pour téléchargement)

---

## 📅 Étapes d'installation

### 1. Télécharger MobaXterm

1. Rendez-vous sur le site officiel : https://mobaxterm.mobatek.net/
2. Cliquez sur **Download**
3. Choisissez :
   - **Home Edition (Free version)**
   - **Installer edition** (recommandé)

### 2. Installer MobaXterm

1. Double-cliquez sur le fichier téléchargé (ex : `MobaXterm_installer_vYY.ZZ.exe`)
2. Suivez l'assistant d'installation :
   - Dossier d'installation par défaut : `C:\Program Files (x86)\Mobatek\MobaXterm`
   - Optionnel : créer un raccourci sur le Bureau
   - Cliquez sur **Installer**
3. Cliquez sur **Terminer** pour lancer le logiciel

---

## 🔧 Premier lancement & configuration

1. Au premier démarrage, une fenêtre "Welcome" s'affiche
2. Vous pouvez personnaliser les paramètres via : **Settings → Configuration**
3. Pour utiliser SSH :
   - **Settings → Configuration → SSH → Use internal SSH agent “MobAgent”**
   - Ajoutez vos clés SSH via **Tools → MobaKeyGen**

---

## 🌐 Fonctionnalités principales

| Fonction         | Description                                  |
| ---------------- | -------------------------------------------- |
| **SSH**          | Connexion sécurisée à des serveurs distants   |
| **X11 forwarding** | Exécution d'applications graphiques Unix     |
| **RDP, VNC, FTP** | Support d'autres protocoles de connexion    |
| **SFTP intégré** | Transfert de fichiers graphique             |
| **Unix tools**   | Bash, grep, rsync, curl, etc. inclus        |

---

## 🔄 Mise à jour

1. **Automatique** : notification interne
2. **Manuelle** : https://mobaxterm.mobatek.net/download-home-edition.html

---

## 🔎 Exemple de connexion SSH

1. Cliquez sur **Session → SSH**
2. Remplissez :
   - **Remote host** : `adresse_du_serveur`
   - **Specify username** : `votre_utilisateur`
3. (Optionnel) : **Advanced SSH settings → Use private key**
4. Cliquez sur **OK**

---

## 🗂️ Désinstallation

1. Paramètres Windows → Applications
2. Recherchez **MobaXterm** → **Désinstaller**

---

## 🗋 Résumé rapide

| Étape          | Action                                               |
| -------------- | ---------------------------------------------------- |
| 1. Téléchargement  | Depuis https://mobaxterm.mobatek.net/              |
| 2. Installation   | Exécuter le fichier .exe, suivre l'assistant        |
| 3. Configuration  | Paramétrer SSH, apparence, clés SSH si besoin       |
| 4. Utilisation     | Sessions SSH, SFTP, RDP, outils Unix intégrés        |

---

## 🔍 Support et documentation

- Documentation officielle : https://mobaxterm.mobatek.net/documentation.html
- FAQ & Support : https://mobaxterm.mobatek.net/support.html
