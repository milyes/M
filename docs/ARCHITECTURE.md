# 🏗️ LearnLinkc - Architecture Multi-Plateforme

## Vue d'ensemble

LearnLinkc est une plateforme éducative complète conçue pour fonctionner sur 4 plateforme:
- **Web** (React + Vite)
- **Mobile** (React Native + Expo)
- **Desktop** (Electron)
- **Backend API** (Node.js + Express)

## Architecture générale

```
┌─────────────────────────────────────────────┐
│        Frontend Layer                        │
├──────────────┬──────────────┬────────────────┤
│   Web/React  │   Mobile/RN  │ Desktop/Electron
└──────────────┴──────────────┴────────────────┘
                      │
            ┌─────────┴─────────┐
            │   API Gateway     │
            │  (Express/Node)   │
            └─────────┬─────────┘
                      │
        ┌─────────────┴─────────────┐
        │   Database Layer           │
        │  (PostgreSQL + Redis)      │
        └────────────────────────────┘
```

## Technologies utilisées

### Backend
- **Node.js + Express** - Framework API
- **PostgreSQL** - Base de données relationnelle
- **Redis** - Cache et sessions
- **JWT** - Authentification
- **Joi** - Validation des données

### Frontend Web
- **React 18** - Framework UI
- **Vite** - Build tool rapide
- **Tailwind CSS** - Styling
- **Zustand** - State management
- **Axios** - HTTP client

### Mobile
- **React Native** - Framework mobile cross-platform
- **Expo** - Tooling React Native
- **TypeScript** - Type safety

### Desktop
- **Electron** - Framework desktop
- **Electron Builder** - Empaquetage

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Local development
- **GitHub Actions** - CI/CD

## API Endpoints

```
GET    /api/health              # Check server status
GET    /api/courses             # Get all courses
POST   /api/courses             # Create course (admin)
GET    /api/courses/:id         # Get course details
POST   /api/auth/register       # User registration
POST   /api/auth/login          # User login
POST   /api/auth/logout         # User logout
GET    /api/user/profile        # Get user profile
POST   /api/user/favorites      # Add to favorites
GET    /api/user/favorites      # Get user favorites
```

---

**Version**: 1.0.0
**Last Updated**: June 2026
