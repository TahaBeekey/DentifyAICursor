<div align="center">
<img width="1200" height="475" alt="DentifyAI Banner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />

# DentifyAI - Automation pour Dentistes

**Automatisez votre cabinet dentaire avec une IA conversationnelle sur WhatsApp**

[![TypeScript](https://img.shields.io/badge/TypeScript-5.8-blue)](https://www.typescriptlang.org/)
[![React](https://img.shields.io/badge/React-19.2-blue)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Vite-6.2-purple)](https://vitejs.dev/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

</div>

## 📋 À propos

DentifyAI est une landing page de haute conversion conçue pour présenter une solution d'automatisation complète pour les cabinets dentaires au Maroc. Cette application React/TypeScript offre une expérience utilisateur premium avec des animations fluides et un design moderne.

### ✨ Fonctionnalités

- 🎨 **Design Premium** - Interface utilisateur moderne avec animations fluides
- 📱 **Responsive** - Optimisé pour tous les appareils (mobile, tablette, desktop)
- ⚡ **Performance** - Construit avec Vite pour des temps de chargement rapides
- 🎯 **Haute Conversion** - Optimisé pour convertir les visiteurs en clients
- 🌐 **Multilingue** - Support du Français, Darija et Arabizi
- 📊 **Calculateur de ROI** - Outil interactif pour estimer les gains potentiels
- 💬 **Démo Interactive** - Démonstration en temps réel de l'expérience WhatsApp

## 🚀 Démarrage rapide

### Prérequis

- **Node.js** 18+ (recommandé: 20+)
- **npm** ou **yarn** ou **pnpm**

### Installation

1. **Cloner le repository**
   ```bash
   git clone https://github.com/TahaBeekey/DentifyAICursor.git
   cd DentifyAICursor
   ```

2. **Installer les dépendances**
   ```bash
   npm install
   ```

3. **Configurer les variables d'environnement**
   
   Créez un fichier `.env.local` à la racine du projet :
   ```env
   GEMINI_API_KEY=your_gemini_api_key_here
   ```
   
   > 💡 Vous pouvez copier `.env.example` et le renommer en `.env.local`

4. **Lancer l'application en mode développement**
   ```bash
   npm run dev
   ```
   
   L'application sera accessible sur `http://localhost:3000`

## 📦 Scripts disponibles

```bash
# Développement
npm run dev          # Lance le serveur de développement

# Production
npm run build        # Construit l'application pour la production
npm run preview      # Prévisualise la build de production
```

## 🏗️ Structure du projet

```
DentifyAICursor/
├── App.tsx              # Composant principal de l'application
├── index.tsx            # Point d'entrée React
├── index.html           # Template HTML avec styles intégrés
├── vite.config.ts       # Configuration Vite
├── tsconfig.json        # Configuration TypeScript
├── package.json         # Dépendances et scripts npm
├── metadata.json        # Métadonnées du projet
└── README.md           # Documentation
```

## 🛠️ Technologies utilisées

- **React 19.2** - Bibliothèque UI
- **TypeScript 5.8** - Typage statique
- **Vite 6.2** - Build tool et dev server
- **Tailwind CSS** (via CDN) - Framework CSS utilitaire
- **Lucide React** - Icônes modernes
- **Cal.com** - Intégration de réservation

## 📝 Configuration

### Variables d'environnement

| Variable | Description | Requis |
|----------|-------------|--------|
| `GEMINI_API_KEY` | Clé API Google Gemini | Optionnel* |

*Note: Actuellement, l'application fonctionne sans cette clé, mais elle peut être utilisée pour des fonctionnalités futures.

## 🎨 Personnalisation

### Modifier les couleurs

Les couleurs principales sont définies dans `index.html` via les variables CSS :

```css
:root {
  --primary-blue: #0071e3;
  --deep-blue: #001a35;
  --floating-blue: #3b82f6;
}
```

### Modifier le contenu

Le contenu principal se trouve dans `App.tsx`. Vous pouvez modifier :
- Les textes des sections
- Les valeurs par défaut du calculateur
- Les liens de réservation (Cal.com)

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👤 Auteur

**Taha Beekey**

- GitHub: [@TahaBeekey](https://github.com/TahaBeekey)
- Projet: [DentifyAI](https://github.com/TahaBeekey/DentifyAICursor)

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :
1. Fork le projet
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📞 Support

Pour toute question ou support, vous pouvez :
- Ouvrir une [issue](https://github.com/TahaBeekey/DentifyAICursor/issues)
- Contacter via [Cal.com](https://cal.com/tahabekey/dentifyai-audit)

## 🙏 Remerciements

- [Vite](https://vitejs.dev/) pour l'outil de build incroyablement rapide
- [React](https://react.dev/) pour la bibliothèque UI
- [Lucide](https://lucide.dev/) pour les icônes
- [Tailwind CSS](https://tailwindcss.com/) pour le framework CSS

---

<div align="center">
Made with ❤️ for Moroccan dental clinics
</div>
