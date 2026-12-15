# 🚀 Guide Setup Complet - LearnLinkc

## Étape 1: Prérequis

### Installer les outils nécessaires

#### macOS
```bash
brew install node@18
brew install yarn
brew install docker
```

#### Windows
- Télécharger [Node.js 18 LTS](https://nodejs.org/)
- Télécharger [Yarn](https://yarnpkg.com/getting-started/install)
- Télécharger [Docker Desktop](https://www.docker.com/products/docker-desktop)

#### Linux (Ubuntu/Debian)
```bash
curl -sL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs yarn docker.io docker-compose
```

## Étape 2: Installation

```bash
git clone https://github.com/milyes/M.git
cd M
git checkout refactor/multi-platform-architecture
yarn install-all
```

## Étape 3: Configuration

```bash
cp backend/.env.example backend/.env
# Éditer backend/.env avec vos valeurs
```

## Étape 4: Démarrage

### Option A: Docker Compose
```bash
docker-compose up -d
```

### Option B: Manuel
```bash
# Terminal 1
cd backend && yarn dev

# Terminal 2
cd frontend && yarn dev
```

## Vérification

```bash
# Backend
curl http://localhost:3000/api/health

# Frontend
open http://localhost:3001
```

---

**Prêt à développer! 🚀**
