# Documentation d'installation de Visual Studio Code (VS Code) sous Windows

## ✨ Présentation de Visual Studio Code

Visual Studio Code (VS Code) est un éditeur de code source puissant, gratuit et open source développé par Microsoft. Il prend en charge de nombreux langages et propose une large gamme d'extensions.

---

## ✅ Prérequis

- Windows 7, 8, 10, 11 (64-bit recommandé)
- Droits administrateur (optionnel mais recommandé)
- Connexion Internet pour le téléchargement

---

## 📅 Méthode 1 : Installation graphique (GUI)

### 1. Télécharger VS Code

1. Rendez-vous sur le site officiel : https://code.visualstudio.com/
2. Cliquez sur **Download for Windows** (User Installer recommandé)

### 2. Installer VS Code

1. Double-cliquez sur le fichier téléchargé (ex : `VSCodeUserSetup-x64-X.X.X.exe`)
2. Suivez l'assistant :
   - **Accepter le contrat de licence**
   - **Choisir le dossier d'installation**
   - **Créer un raccourci sur le bureau (optionnel)**
   - **Ajouter "Ouvrir avec Code" dans le menu contextuel (recommandé)**
3. Cliquez sur **Installer**
4. Cliquez sur **Terminer** (option pour lancer VS Code immédiatement)

---

## 📟 Méthode 2 : Installation en ligne de commande (Winget)

### 1. Vérifier la disponibilité de Winget

```powershell
winget --version
```

Si non installé, récupérez-le ici : https://learn.microsoft.com/fr-fr/windows/package-manager/winget/

### 2. Installer VS Code avec Winget

```powershell
winget install --id Microsoft.VisualStudioCode -e
```

### 3. Mise à jour avec Winget

```powershell
winget upgrade --id Microsoft.VisualStudioCode
```

---

## ⚙️ Configuration initiale

1. **Choisir le thème** : clair, sombre, etc.
2. **Installation d'extensions** :
   - Python : `ms-python.python`
   - C/C++ : `ms-vscode.cpptools`
   - Docker : `ms-azuretools.vscode-docker`

3. **Configurer les paramètres** : `File → Preferences → Settings`

---

## 🔧 Exemple d'installation d'extensions (en ligne de commande)

```powershell
code --install-extension ms-python.python
code --install-extension ms-vscode.cpptools
```

Si `code` n'est pas reconnu :
- **Ajouter au PATH** : `View → Command Palette → "Shell Command: Install 'code' command in PATH"`

---

## 🗂️ Désinstallation

### Graphique :
1. Paramètres Windows → Applications → Rechercher **Visual Studio Code** → **Désinstaller**

### En ligne de commande :
```powershell
winget uninstall --id Microsoft.VisualStudioCode
```

---

## 🗋 Résumé rapide

| Méthode          | Commande / Action                                |
| ---------------- | ------------------------------------------------ |
| **Graphique**    | Télécharger l'exécutable depuis le site officiel |
| **CLI (Winget)** | `winget install --id Microsoft.VisualStudioCode -e` |
| **Mise à jour**  | `winget upgrade --id Microsoft.VisualStudioCode` |
| **Extensions**   | `code --install-extension <extension_id>`        |

---

## 🔍 Support et documentation

- Site officiel : https://code.visualstudio.com/
- Marketplace extensions : https://marketplace.visualstudio.com/VSCode
- Documentation : https://code.visualstudio.com/docs
