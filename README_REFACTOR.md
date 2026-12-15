# 🚀 LearnLinkc - Architecture Multi-Plateforme

> **Transformation du projet vers une plateforme éducative moderne, scalable et multi-plateforme**

## 👀 Vue d'ensemble

LearnLinkc est une **plateforme éducative complète** conçue pour offrir une expérience d'apprentissage cohérente sur:

- 🌐 **Web** - React + Vite + Tailwind
- 📱 **Mobile** - React Native + Expo
- 🖥️ **Desktop** - Electron
- 🔌 **Backend API** - Node.js + Express + PostgreSQL

## 🚀 Quick Start

```bash
# Installation
git clone https://github.com/milyes/M.git && cd M
git checkout refactor/multi-platform-architecture
yarn install-all

# Configuration
cp backend/.env.example backend/.env

# Démarrage
docker-compose up -d
```

## 📊 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/health` | Check server |
| GET | `/api/courses` | List courses |
| GET | `/api/courses/:id` | Get course |
| POST | `/api/auth/register` | Register user |
| POST | `/api/auth/login` | Login user |

## 📖 Documentation

- [Architecture complète](docs/ARCHITECTURE.md)
- [Guide setup détaillé](docs/SETUP.md)

---

**Version**: 1.0.0-alpha
**Status**: 🚧 En développement
