# 🍦 La Glacita — Site web

Site web pour **La Glacita**, glacier ambulant à vélo triporteur à Lambesc (13410).  
Glaces artisanales **ANTOLIN** — crèmes glacées et sorbets.

📘 **Page Facebook :** [La Glacita](https://www.facebook.com/profile.php?id=61588989376956)  
🌐 **Site en ligne :** https://neush99.github.io/glacita/

---

## Structure du projet

```
GLACITA/
├── index.html              ← version choisie (copier ici après décision)
├── config.js               ← ⭐ FICHIER DE CONFIGURATION (horaires, tarifs, actus)
├── version-fun.html        ← Proposition 1 : style Fun & animé
├── version-coloree.html    ← Proposition 2 : style Coloré & graphique
├── version-mediterraneen.html ← Proposition 3 : style Méditerranéen & élégant
├── Sources/
│   ├── logo2.jpeg          ← logo principal
│   ├── logo_noir.jpg       ← logo variante
│   ├── image_velo.jpg      ← photo du vélo triporteur
│   ├── image_glaces.jpg    ← photo des glaces
│   └── images_parfum.jpg   ← carte des parfums (à mettre à jour régulièrement)
├── deploy.ps1              ← script de déploiement (vérif locale + push GitHub)
├── CLAUDE.md               ← instructions pour l'assistant IA
├── CHANGELOG.md            ← historique des modifications
└── README.md               ← ce fichier
```

---

## Mettre à jour le contenu

**Tout le contenu modifiable est dans `config.js`** — pas besoin de toucher aux HTML.

### Modifier les horaires
Ouvrez `config.js` et éditez la section `schedule` :
```js
{ day: "Lundi", location: "Skate Parc de Lambesc", hours: "15h – 18h", emoji: "🛹", active: true }
```
Mettez `active: false` pour masquer un jour temporairement.

### Ajouter une actualité
Ajoutez un objet **EN HAUT** du tableau `news` dans `config.js` :
```js
{
  date: "2025-06-15",
  title: "Nouveau parfum : Citron de Provence !",
  text: `Découvrez notre nouveauté…`,
  image: "Sources/ma-photo.jpg",  // optionnel
  link: "https://facebook.com/...", // optionnel
  linkLabel: "Voir sur Facebook"
}
```

### Mettre à jour la carte des parfums
Remplacez simplement le fichier `Sources/images_parfum.jpg` par la nouvelle version.

---

## Déployer sur GitHub Pages

### Première fois
1. Créer le repo sur GitHub : https://github.com/new (nom suggéré : `glacita`)
2. Dans le dossier du projet, ouvrir PowerShell :
```powershell
git init
git remote add origin https://github.com/neush99/glacita.git
git add .
git commit -m "Initial commit 🍦"
git push -u origin main
```
3. Dans les Settings du repo → Pages → Source : `main` branch → `/root`
4. Votre site sera accessible à : https://neush99.github.io/glacita/

### Mises à jour suivantes
Lancez `deploy.ps1` qui ouvre le site en local pour vérification, puis pousse automatiquement.

---

## Choisir une version

1. Ouvrez les 3 fichiers HTML dans votre navigateur pour comparer
2. Copiez la version choisie vers `index.html` :
   - Windows : `copy version-fun.html index.html`
   - Ou simplement renommer/copier dans l'explorateur
3. Déployez avec `deploy.ps1`

---

*Site réalisé avec ❤️ — HTML / CSS / JS vanilla, aucune dépendance externe.*
