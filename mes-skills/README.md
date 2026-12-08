# mes-skills

Ma liste de skills pour Claude Code, installable en une commande sur n'importe quel PC et dans n'importe quel projet.

## Contenu

| Fichier | Rôle |
|---|---|
| `skills.txt` | La liste des skills (un dépôt par ligne) |
| `install-skills.ps1` | Installe tout ce qui est dans `skills.txt` |

## 1. Première mise en place (une seule fois)

```powershell
cd C:\Users\pc
git clone https://github.com/Lulu-byte-byte/mes-skills.git
cd mes-skills
```

Si PowerShell refuse d'exécuter le script :

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## 2. Installer les skills

**Pour tous les projets (recommandé) :**

```powershell
C:\Users\pc\mes-skills\install-skills.ps1
```

**Pour un seul projet** (les skills seront dans le dossier du projet et pourront être commités avec lui) :

```powershell
cd C:\Users\pc\mbemnova\jobforme
C:\Users\pc\mes-skills\install-skills.ps1 -Projet
```

Quand l'installateur pose des questions, choisir **Claude Code** comme agent.

Vérifier : `npx skills list -g` (ou regarder `$HOME\.claude\skills`).

## 3. Utiliser les skills

Dans n'importe quel projet :

```powershell
cd C:\chemin\vers\mon-projet
claude
```

Puis demander normalement, Claude choisit le bon skill tout seul :

| Demande | Skill utilisé |
|---|---|
| « Refais la page d'accueil sans look générique IA » | anti-ai-slop-ui |
| « Réécris ce texte pour qu'il soit plus naturel » | humanizer / anti-ai-slop-writing |
| « Fais un audit SEO du site » | seo-audit |
| « Comment être cité par ChatGPT / Perplexity ? » | ai-seo |
| « Planifie le contenu du blog sur 3 mois » | content-strategy |
| « Aide-moi à fixer les tarifs des abonnements » | pricing-strategy |
| « Crée une affiche / un visuel » | canvas-design |
| « Trouve un skill pour faire X » | find-skills |

On peut aussi forcer : « utilise le skill seo-audit ». Taper `/skills` dans Claude Code pour voir la liste chargée.

> Claude Code demande un abonnement payant (Pro ou plus). Sur claude.ai (web / appli), ces skills ne sont pas lus depuis le PC : il faut zipper le dossier d'un skill et l'importer dans les paramètres.

## 4. Ajouter ou retirer un skill

1. Trouver son identifiant : `npx skills find <nom>`
2. Ajouter une ligne dans `skills.txt` (ou mettre `#` devant pour la désactiver)
3. Enregistrer sur GitHub :

```powershell
git add .
git commit -m "Ajout du skill X"
git push
```

4. Sur un autre PC : `git pull` puis relancer `install-skills.ps1`.

## 5. Sécurité

Un skill, ce sont des instructions que l'agent suit. Avant d'ajouter un skill inconnu, lire son `SKILL.md` sur skills.sh ou GitHub. Préférer les skills avec beaucoup d'installations.
