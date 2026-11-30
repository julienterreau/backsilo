# BackSilo — SaaS

Générateur SaaS de fiches SEO multilingues pour silos d'indexation Google.

## Plans tarifaires (rebalancés)

| Plan | Prix | Articles | Langues |
|---|---|---|---|
| **Essai Gratuit** | 0$ | 2 articles | 1 langue (🇬🇧 EN) |
| **Pro** | 8$/mois | 30 articles/mois | 3 langues (🇬🇧 EN, 🇪🇸 ES, 🇩🇪 DE) |
| **Premium** | 19,99$/mois | illimité | 5 langues (🇬🇧 EN, 🇪🇸 ES, 🇩🇪 DE, 🇮🇹 IT, 🇵🇹 PT) |

## Logo & identité visuelle

- **Nom** : BackSilo (CamelCase)
- **Logo** : le "o" final stylisé en cible/objectif caméra (anneau noir + point rouge)
- **Couleurs** : noir (#0A0A0A), blanc (#FFFFFF), rouge (#D81E1E)
- **Typo** : Poppins (sans-serif géométrique, Google Fonts)
- **Style** : minimaliste, thème clair, contraste élevé

## Fonctionnalités

- **Import automatique depuis Sitemap XML** (jusqu'à 50 URLs d'un clic)
- **Génération IA via Google Gemini 1.5 Flash** (clé API fournie par l'utilisateur)
- **Onglets de copie par langue** (EN, ES, DE, IT, PT, Tout) — verrouillés selon le plan
- **Détection automatique du retour Stripe** (`?success=pro` ou `?success=premium`)
- **Mode Admin** discret (mot de passe : `RUSTY2026`)

## Déploiement

### Option 1 — Coolify (recommandé pour votre VPS)

1. Dans Coolify, crée une nouvelle ressource de type **Dockerfile** (ou connectez ce repo GitHub)
2. Configurez le domaine : `https://backsilo.rustyjamesblog.link` (ou un sous-domaine de votre choix)
3. Deployez — Coolify build le Dockerfile (nginx:alpine + index.html) et sert le site

### Option 2 — Docker direct

```bash
docker build -t backsilo .
docker run -d -p 8082:80 --name backsilo --restart unless-stopped backsilo
```

### Option 3 — Fichier statique

Copiez `index.html` sur n'importe quel hébergement statique (Netlify, Vercel, GitHub Pages).

## Configuration Stripe (obligatoire pour activer les paiements)

1. Créez 2 Payment Links sur https://dashboard.stripe.com/payment-links :
   - **Pro** : 8$/mois récurrent — URL de retour : `https://votre-domaine/?success=pro`
   - **Premium** : 19,99$/mois récurrent — URL de retour : `https://votre-domaine/?success=premium`

2. Modifiez `index.html`, section `STRIPE_LINKS` :

```javascript
const STRIPE_LINKS = {
  pro:     "https://buy.stripe.com/VOTRE_VRAI_LIEN_PRO",
  premium: "https://buy.stripe.com/VOTRE_VRAI_LIEN_PREMIUM"
};
```

3. Redéployez.

## Configuration Gemini

Chaque utilisateur fournit sa propre clé API Gemini dans le champ prévu. Obtenez une clé gratuite sur :
https://aistudio.google.com/apikey

## Sécurité

- Le mot de passe admin `RUSTY2026` est en clair dans le code. **Changez-le** avant la mise en production.
- Les quotas utilisateurs sont stockés dans `localStorage` (côté navigateur).
- La clé API Gemini est saisie par l'utilisateur final, pas stockée sur le serveur.

## Stack technique

- HTML/CSS/JS vanilla (zéro dépendance, zéro build)
- Poppins (Google Fonts) pour la typo
- nginx:alpine pour servir le fichier
- API Google Gemini 1.5 Flash pour la génération
- API allorigins.win comme proxy CORS pour lire les articles et sitemaps
