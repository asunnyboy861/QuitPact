# Git Repositories

## Main App (iOS Application)

| Item | Value |
|------|-------|
| **Repository Name** | QuitPact |
| **Git URL** | git@github.com:asunnyboy861/QuitPact.git |
| **Repo URL** | https://github.com/asunnyboy861/QuitPact |
| **Visibility** | Public |
| **Primary Language** | Swift |
| **GitHub Pages** | ✅ **ENABLED** (from `/docs` folder) |

## Policy Pages (Deployed from Main Repository /docs)

| Page | URL | Status |
|------|-----|--------|
| Landing Page | https://asunnyboy861.github.io/QuitPact/ | ⏳ Pending |
| Support | https://asunnyboy861.github.io/QuitPact/support.html | ⏳ Pending |
| Privacy Policy | https://asunnyboy861.github.io/QuitPact/privacy.html | ⏳ Pending |
| Terms of Use | https://asunnyboy861.github.io/QuitPact/terms.html | ⏳ Pending |

## Repository Structure

```
QuitPact/
├── QuitPact/                          # iOS App Source Code
│   ├── QuitPact.xcodeproj/            # Xcode Project
│   └── QuitPact/                      # Swift Source Files
│       ├── Views/
│       │   ├── Onboarding/
│       │   ├── Dashboard/
│       │   ├── Pack/
│       │   ├── SOS/
│       │   ├── Challenges/
│       │   ├── Relapse/
│       │   ├── Settings/
│       │   └── Components/
│       ├── Models/
│       ├── Managers/
│       ├── Services/
│       └── Utilities/
├── docs/                              # Policy Pages (GitHub Pages source)
│   ├── index.html                     # Landing Page
│   ├── support.html                   # Support Page
│   ├── privacy.html                   # Privacy Policy
│   └── terms.html                     # Terms of Use
├── .github/workflows/
│   └── deploy.yml                     # GitHub Pages deployment
├── us.md                              # English Development Guide
├── keytext.md                         # App Store Metadata
├── capabilities.md                    # Capabilities Configuration
├── icon.md                            # App Icon Details
├── price.md                           # Pricing Configuration
└── nowgit.md                          # This File
```
