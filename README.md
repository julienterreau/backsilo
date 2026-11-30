# BackSilo — SaaS d'Indexation Multilingue

Indexez votre site ou blog dans le monde entier. Vos articles, produits et pages de blog deviennent visibles dans toutes les langues, pour plus de lectures, plus de commandes et plus de trafic.

## Plans tarifaires

| Plan | Prix | Articles | Langues |
|---|---|---|---|
| **Essai gratuit** | 0 $ | 2 articles | 1 langue (🇬🇧 EN) |
| **Pro** | 8 $/mois | 30 articles/mois | 3 langues (🇬🇧 EN, 🇪🇸 ES, 🇩🇪 DE) |
| **Premium** | 19,99 $/mois | illimité | 5 langues (🇬🇧 EN, 🇪🇸 ES, 🇩🇪 DE, 🇮🇹 IT, 🇵🇹 PT) |

## Logo & identité visuelle

- **Nom** : BackSilo
- **Logo** : cercle sombre avec barres d'égaliseur (la barre centrale en rouge #ff4d5e) + texte "BackSilo" (le "o" final en rouge)
- **Fichiers** :
  - `backsilo-logo.svg` — logo principal (270×84)
  - `backsilo-logos-pistes.svg` — trois pistes de déclinaison (760×230)
- **Couleurs** : navy #0a0f2c, violet #5b4bff, cyan #22d3ee, rouge #ff4d5e, ambre #ffb547
- **Typo** : Bricolage Grotesque (titres) + DM Sans (corps) via Google Fonts
- **Thème** : clair par défaut, dark mode automatique via `prefers-color-scheme`

## Fonctionnalités

- Landing page marketing complète (hero, bénéfices, tarifs, FAQ)
- Hero avec SVG animé (5 silos de langues reliés par balises hreflang)
- Import automatique depuis Sitemap XML (jusqu'à 50 URLs)
- Génération de fiches SEO par langue (HTML sémantique ou Markdown)
- Onglets de copie par langue, verrouillés selon le plan
- Détection du retour Stripe (`?success=pro` / `?success=premium`)
- Notifications toast
- Responsive mobile + support `prefers-reduced-motion`

## Déploiement

### Coolify (recommandé)

1. New Resource → Public Repository → `julienterreau/backsilo`
2. Coolify détecte le Dockerfile automatiquement
3. Domaine : `https://backsilo.rustyjamesblog.link`
4. Deploy

### Docker direct

```bash
docker build -t backsilo .
docker run -d -p 8082:80 --name backsilo --restart unless-stopped backsilo
```

## Configuration Stripe

1. Créez 2 Payment Links sur https://dashboard.stripe.com/payment-links :
   - **Pro** : 8$/mois récurrent — URL de retour : `https://votre-domaine/?success=pro`
   - **Premium** : 19,99$/mois récurrent — URL de retour : `https://votre-domaine/?success=premium`

2. Modifiez `index.html`, ligne `var STRIPE={pro:"",premium:""}` :

```javascript
var STRIPE={
  pro:"https://buy.stripe.com/VOTRE_LIEN_PRO",
  premium:"https://buy.stripe.com/VOTRE_LIEN_PREMIUM"
};
```

3. Redéployez.

## Stack technique

- HTML/CSS/JS vanilla (zéro dépendance, zéro build)
- Bricolage Grotesque + DM Sans (Google Fonts)
- nginx:alpine pour servir les fichiers
- SVG inline pour le logo et l'animation des silos
