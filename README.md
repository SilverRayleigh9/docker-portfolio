# Projet Docker Portfolio

Ce projet est un site web portfolio basé sur Docker, construit avec React et Vite, utilisant Nginx pour le déploiement en production et Traefik pour le routage et SSL.

## Flux de Développement

### Développement en Temps Réel avec HMR

Ce projet prend désormais en charge le développement en temps réel avec Hot Module Replacement (HMR), vous permettant de voir les changements immédiatement sans avoir à reconstruire manuellement.

Pour démarrer l'environnement de développement :

```bash
# Démarrer le serveur de développement
# Le flag -p assure un nommage cohérent des conteneurs
docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml up -d vite-dev
```

Une fois démarré, vous pouvez accéder à votre site à :
- https://portfolio.deepbird.wip

Tous les changements que vous apportez à votre code seront immédiatement reflétés dans le navigateur sans avoir besoin de rafraîchir la page.

### Comment Ça Fonctionne

L'environnement de développement :
- Utilise le serveur de développement de Vite avec Hot Module Replacement
- S'exécute dans un conteneur Docker
- Est accessible via Traefik avec SSL
- Reconstruit et met à jour automatiquement le navigateur lorsque les fichiers changent

### Déploiement en Production

Pour le déploiement en production, vous utilisez toujours le processus de build :

```bash
# Construire les assets de production
./yarn build

# Déployer en utilisant la configuration de production
docker-compose -f docker-compose-base.yml -f docker-compose-prod.yml up -d
```

Cela crée une build optimisée dans le dossier `dist` que Nginx sert en production.

## Structure du Projet

- `www/` : Contient l'application React/Vite
- `docker/` : Contient les fichiers de configuration Docker
- `config/` : Contient la configuration Traefik
- `docker-compose-*.yml` : Fichiers Docker Compose pour différents environnements

## Commandes

- `docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml up -d vite-dev` : Démarrer l'environnement de développement avec HMR
- `docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml down` : Arrêter l'environnement de développement
- `./yarn build` : Construire les assets de production
- `./yarn [command]` : Exécuter n'importe quelle commande Yarn dans le conteneur devtools

## Script de Déploiement

Le script `deploy` permet de déployer l'application en environnement de pré-production (local) ou de production (via SSH).

### Commandes principales

- `./deploy init` : Initialise le dépôt local de référence
- `./deploy preprod` : Déploie en pré-production (local)
- `./deploy mep-prod` : Déploie en production (via SSH)

### Options prises en charge

- `-y, --yes` : Auto-confirme les actions
- `-n, --dry-run` : Exécute rsync en simulation (sans écrire)

## Comment tester la préprod ?

Voici la procédure recommandée pour tester la préproduction (préprod) en local.

1. Prérequis
   - Avoir un fichier `deploy.ini` correctement renseigné (au minimum: `git_remote_repo`, `git_local_repo`, `git_branch`, `www_path`).
   - Outils installés: `git`, `rsync`, `realpath`, `composer`, `yarn`.

2. Initialiser le dépôt de référence (une seule fois)
   - `./deploy init`
   - Cette commande clone le dépôt distant défini par `git_remote_repo` dans le dossier `git_local_repo`.

3. Lancer une simulation (dry-run)
   - `./deploy preprod --dry-run`
   - Affiche les fichiers qui seraient synchronisés de `git_local_repo` vers `www` sans rien modifier.

4. Exécuter la préprod (déploiement local)
   - `./deploy preprod`
   - Étapes effectuées: rsync du dépôt de référence vers `www`, installation Composer (no-dev), build front (yarn), migrations Doctrine, clear du cache, ajustement des permissions.

5. Vérifier l’affichage en local (optionnel)
   - Si vous servez l’app via Docker en préprod: `docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-preprod.yml up -d`
   - Puis ouvrez l’URL configurée (ex: https://portfolio.deepbird.wip).

6. Dépannage rapide
   - Erreur d’URL Git: vérifiez `git_remote_repo` (format accepté: `git@...:.git` ou `https://... .git`).
   - "Repo de référence non initialisé": lancez `./deploy init`.
   - Problèmes de permissions: le script applique `permissions_mode` sur `www/` et 775 sur `var/cache` et `var/log`.
   - Simulation utile: ajoutez `--dry-run` pour auditer sans risque.