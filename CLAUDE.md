# CLAUDE.md — Instructions pour l'assistant IA

## Contexte du projet

Site web statique (HTML/CSS/JS vanilla) pour **La Glacita**, glacier ambulant sur vélo triporteur à Lambesc (13410, Bouches-du-Rhône).  
La propriétaire s'appelle **Alice**. Les glaces sont de la marque **ANTOLIN** (artisan glacier).

**Repo GitHub :** https://github.com/neush99/glacita  
**URL site :** https://neush99.github.io/glacita/  
**Page Facebook :** https://www.facebook.com/profile.php?id=61588989376956

---

## Architecture

- **`config.js`** : source unique de vérité pour les données (horaires, tarifs, actualités, paiements). Toutes les modifications de contenu passent par là.
- **`version-*.html`** : 3 propositions visuelles distinctes, partagent la même logique JS.
- **`index.html`** : version choisie finale (copie de l'une des 3 versions).
- **`Sources/`** : assets image. `images_parfum.jpg` est mis à jour régulièrement.

---

## Contact

- Téléphone : 06 51 78 19 74
- Messenger : https://m.me/61588989376956
- Facebook : https://www.facebook.com/profile.php?id=61588989376956

---

## Tarifs actuels (vérifier dans config.js)

| Produit          | Prix     |
|------------------|----------|
| 1 boule          | 3 €      |
| 2 boules         | 5 €      |
| 3 boules         | 6,50 €   |
| Cornet sans gluten | +0,50 € |

Paiements : espèces, carte bancaire.

---

## Horaires (vérifier dans config.js)

| Jour     | Lieu                         | Horaires      |
|----------|------------------------------|---------------|
| Lundi    | Skate Parc de Lambesc        | 15h – 18h     |
| Mardi    | École Jeanne d'Arc           | 16h15 – 18h   |
| Vendredi | Square centre-ville          | 15h – 18h     |
| Dimanche | Place des Héros et Martyrs   | 15h – 18h     |

⚠️ Les horaires et lieux évoluent souvent — toujours vérifier dans `config.js`.

---

## Règles importantes

- Ne jamais modifier le HTML directement pour les données (horaires, tarifs, actus) : toujours passer par `config.js`.
- Les 3 versions HTML (`version-fun`, `version-coloree`, `version-mediterraneen`) sont identiques en termes de contenu/logique. Seul le CSS/layout diffère.
- Avant tout déploiement, lancer `deploy.ps1` pour vérifier visuellement en local.
- L'image `Sources/images_parfum.jpg` est remplacée régulièrement — ne pas la référencer en dur autrement.
- Site 100% statique — pas de backend, pas de Node, pas de build.

---

## Workflow de déploiement

```
Modifier config.js (ou HTML/CSS)
       ↓
Lancer deploy.ps1
       ↓
Vérifier visuellement dans le navigateur (localhost:8080)
       ↓
Confirmer → git commit + git push → GitHub Pages publie automatiquement
```

---

## Améliorations futures envisagées

- Formulaire de contact/réservation (Formspree ou Netlify Forms)
- Intégration d'une carte Google Maps pour les emplacements
- Galerie photos des glaces et événements
- Instagram feed si compte créé
- Notifications de changement d'horaires (newsletter ou push)
