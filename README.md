# Olympic Participation Tracker — Angular DevOps Pipeline

[![CI/CD](https://github.com/Thierno-224/angular-devops-pipeline/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Thierno-224/angular-devops-pipeline/actions/workflows/ci.yml)

Application Angular de consultation des participations olympiques et des médailles par pays. Ce projet OpenClassrooms concentre le travail sur la conteneurisation et l'automatisation des tests, des builds et des releases.

## Stack technique

- Angular 20.3, TypeScript, Node.js 22.18.0, npm
- Jasmine/Karma, Bash, Docker, NGINX 1.27
- GitHub Actions, GitHub Container Registry et semantic-release

## Démarrage

Avec Git, Node.js 22.18.0 et npm :

```bash
git clone https://github.com/Thierno-224/angular-devops-pipeline.git
cd angular-devops-pipeline
npm ci
npm start
```

Ouvrir [localhost:4200](http://localhost:4200).

Avec Docker et Docker Compose, depuis la racine :

```bash
docker compose up -d --build
```

L'application est servie par NGINX sur [localhost](http://localhost) (port 80). Arrêt : `docker compose down`.

## Tests et build

Chrome ou Chromium doit être accessible pour les tests.

```bash
./run-tests.sh
npm run build
```

Le script installe les dépendances, lance les tests en mode non interactif et valide la présence des rapports JUnit XML dans `test-results/`. Le build Angular est généré dans `dist/`.

## Pipeline CI/CD

Le [workflow](.github/workflows/ci.yml) effectue les tests, produit un résumé et conserve les rapports pendant 14 jours. Après un push de branche, un job construit une image Docker AMD64 et la publie dans GHCR :

- Registre : `ghcr.io/thierno-224/angular-devops-pipeline`
- Tag de build : branche et SHA du commit.

Les pull requests vers `main` exécutent les tests sans publication d'image par le job de build. Sur `main`, semantic-release automatise les versions, les notes de version et le changelog selon les Conventional Commits.

Consulter les [exécutions](https://github.com/Thierno-224/angular-devops-pipeline/actions), les [releases](https://github.com/Thierno-224/angular-devops-pipeline/releases) et le [changelog](CHANGELOG.md).

## Organisation

- `src/app/` : composants, pages et services Angular.
- `nginx/` : configuration du serveur web.
- `scripts/` : automatisation des releases.
- `Dockerfile` : build multi-stage Node.js / NGINX.

Projet pédagogique — Thierno Mawiatou Bah.
