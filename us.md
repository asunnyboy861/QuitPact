# QuitPact - iOS Development Guide

## Executive Summary

QuitPact is a social accountability quit smoking and vaping app targeting the US market. Unlike existing quit-smoking apps that focus on individual willpower, QuitPact's core differentiator is its **accountability partner system** — small groups of 3-5 friends who support each other in real-time. Key features include an SOS craving button that instantly notifies partners, a zero-shame relapse recovery system, group challenges with leaderboards, and AI-powered danger day prediction.

**Target Audience**: US adults (18+) trying to quit smoking or vaping who want social support rather than going it alone.

**Key Differentiators**:
- Accountability partner system (3-5 person "Packs") vs. anonymous community chat
- Real-time SOS craving button with instant partner push notifications
- Zero-shame relapse recovery with supportive messaging
- Group challenges with competitive leaderboards
- AI-powered danger day prediction based on behavioral patterns

## Competitive Analysis

| App | Strengths | Weaknesses | Our Advantage |
|-----|-----------|------------|---------------|
| **Smoke Free** | Clean design, data-driven tracking, health timeline, used in clinical trials | Limited community features, basic coping strategies, no real-time partner support | QuitPact offers real-time SOS + accountability partners + group challenges |
| **QuitNow!** | Large global community, 70+ achievements, Apple Watch support, 30+ languages | Community quality issues (harassment, inappropriate content reported), no small-group accountability, no SOS feature | QuitPact uses small trusted circles instead of open chat, SOS button for instant support |
| **Kwit** | Gamification with achievements and cards, CBT-based approach, clean UI | Craving feature provides no real intervention (just logs mood), no partner system, expensive ($7.99/mo) | QuitPact's SOS actually notifies partners in real-time; $3.99/mo is 50% cheaper |
| **EasyQuit** | Completely free, simple interface, slow mode for gradual reduction | No community at all, no accountability features, limited engagement | QuitPact adds social accountability while keeping core tracking free |
| **QuitSure** | Mindfulness-based cognitive reframing, audio sessions | Very expensive ($19.99/mo), no social features, 6-day course format | QuitPact offers ongoing social support at 80% lower cost |

## Apple Design Guidelines Compliance

- **Human Interface Guidelines - Health Apps**: QuitPact follows Apple's guidance for health-related apps by providing encouraging, non-judgmental UI (zero-shame relapse design), clear data visualization, and no fear-based messaging.
- **Privacy**: All personal quit data stored locally via SwiftData; only social data synced via Firestore. No health data leaves the device without explicit consent.
- **Notifications**: Following Apple's guidance on notification quality over quantity — JITAI (Just-In-Time Adaptive Intervention) approach sends notifications only when contextually relevant (danger days, partner SOS), not on fixed schedules.
- **Accessibility**: Dynamic Type support, VoiceOver labels on all interactive elements, sufficient color contrast ratios.
- **Dark Mode**: Designed dark-mode-first following current US design trends; supports light mode toggle.
- **Haptic Feedback**: UIImpactFeedbackGenerator used for key interactions (SOS button, milestone celebrations, check-ins).

## Technical Architecture

- **Language**: Swift 5.9+
- **Framework**: SwiftUI (primary), no UIKit
- **Local Data**: SwiftData (iOS 17+)
- **Cloud Data**: Firebase Firestore (social features only)
- **Authentication**: Firebase Auth (Sign in with Apple, Google, Email)
- **Push Notifications**: Firebase Cloud Messaging (FCM)
- **Encryption**: CryptoKit (end-to-end encrypted partner chat)
- **In-App Purchase**: StoreKit 2
- **Widget**: WidgetKit
- **Apple Watch**: WatchKit + SwiftUI
- **Async**: async/await + Actor (no Combine)
- **Architecture**: MVVM + Repository Pattern + Dependency Injection

## Module Structure

```
QuitPact/
├── QuitPactApp.swift
├── Models/
│   ├── QuitJourney.swift
│   ├── CravingLog.swift
│   ├── Milestone.swift
│   ├── RelapseRecord.swift
│   └── FirestoreModels.swift
├── Views/
│   ├── Onboarding/
│   │   ├── WelcomeView.swift
│   │   ├── AuthView.swift
│   │   ├── ProfileSetupView.swift
│   │   └── QuitProfileView.swift
│   ├── Dashboard/
│   │   ├── DashboardView.swift
│   │   ├── TimerCard.swift
│   │   ├── MoneySavedCard.swift
│   │   ├── HealthTimelineCard.swift
│   │   ├── MilestoneCard.swift
│   │   └── DangerDayCard.swift
│   ├── Pack/
│   │   ├── PackView.swift
│   │   ├── PartnerCard.swift
│   │   ├── PartnerRequestView.swift
│   │   └── InvitePartnerView.swift
│   ├── SOS/
│   │   ├── CravingSOSView.swift
│   │   ├── SOSResponseView.swift
│   │   └── IntensitySlider.swift
│   ├── Challenges/
│   │   ├── ChallengesView.swift
│   │   ├── ChallengeCard.swift
│   │   ├── LeaderboardView.swift
│   │   └── CreateChallengeView.swift
│   ├── Relapse/
│   │   ├── RelapseSupportView.swift
│   │   └── RestartJourneyView.swift
│   ├── Settings/
│   │   ├── SettingsView.swift
│   │   ├── SubscriptionView.swift
│   │   └── ContactSupportView.swift
│   └── Components/
│       ├── Chip.swift
│       ├── FlowLayout.swift
│       └── ProgressBar.swift
├── Managers/
│   ├── AccountabilityPartnerManager.swift
│   ├── CravingSOSManager.swift
│   ├── GroupChallengeManager.swift
│   ├── RelapseRecoveryManager.swift
│   ├── MilestoneManager.swift
│   └── SubscriptionManager.swift
├── Services/
│   ├── FirebaseAuthService.swift
│   ├── FirestoreService.swift
│   └── PushNotificationService.swift
├── Utilities/
│   ├── Constants.swift
│   ├── Extensions.swift
│   └── HealthCalculator.swift
├── QuitPactWidget/
│   ├── QuitPactWidget.swift
│   └── QuitPactWidgetBundle.swift
└── QuitPactWatch/
    ├── QuitPactWatchApp.swift
    └── ContentView.swift
```

## Implementation Flow

1. Set up Xcode project with SwiftData models (QuitJourney, CravingLog, Milestone, RelapseRecord)
2. Implement onboarding flow (Welcome → Auth → Profile Setup → Quit Profile)
3. Build Dashboard with timer card, money saved, health timeline, milestone progress
4. Implement craving log with intensity slider and trigger selection
5. Build accountability partner system with Firestore (invite, accept, group management)
6. Implement SOS craving button with FCM push notifications to partners
7. Build group challenge system with leaderboard
8. Implement relapse recovery with zero-shame supportive messaging
9. Add milestone manager with celebration animations
10. Integrate StoreKit 2 for subscription management
11. Build Settings with policy links, contact support, restore purchases
12. Add WidgetKit support for home screen widgets
13. Add Apple Watch companion app

## UI/UX Design Specifications

- **Color Scheme**:
  - Primary: QuitPact Green #00C853 (health/freedom/hope)
  - SOS Red: #FF1744 (craving SOS button)
  - Success: #00E676, Warning: #FFD600, Error: #FF1744, Info: #448AFF
  - Dark Mode: Background #000000, Surface #1C1C1E, Surface Elevated #2C2C2E
  - Text Primary #FFFFFF, Text Secondary #8E8E93, Divider #38383A

- **Typography**: SF Pro system font
  - Large Title: 34pt Bold (page titles)
  - Title 1: 28pt Bold (section headers)
  - Title 2: 22pt Bold (card titles)
  - Headline: 17pt Semibold (buttons)
  - Body: 17pt Regular (body text)
  - Timer Display: SF Mono 72pt Bold
  - Money Display: SF Mono 48pt Bold

- **Layout**:
  - Card-based dashboard with 16pt base spacing, 24pt section spacing
  - Tab bar: Home, Pack, Challenges, You (4 tabs)
  - iPad: max content width 720pt, centered
  - Generous whitespace, no visual clutter

- **Animations**:
  - SOS button: Red pulse animation + heavy haptic on long press (0.5s)
  - Milestone: Full-screen celebration + light haptic + partner notification
  - Check-in: Green checkmark animation + light haptic
  - Relapse: Warm gradient transition + supportive text (no red/warning)
  - Challenge progress: Smooth progress bar + rank change animation

## Code Generation Rules

- Minimum iOS version: 17.0
- Architecture: MVVM + Repository Pattern
- UI: SwiftUI only (no UIKit)
- Data: SwiftData (local) + Firestore (cloud social data)
- Auth: Firebase Auth (Apple/Google/Email)
- Push: FCM
- Encryption: CryptoKit
- Async: async/await + Actor (no Combine)
- Naming: English camelCase, variables/functions lowercase, types uppercase
- No comments in code unless asked
- Each Manager must have Unit Test

## Build & Deployment Checklist

1. Verify Bundle ID: com.zzoutuo.QuitPact
2. Verify Deployment Target: iOS 17.0
3. Configure Firebase project (Auth + Firestore + FCM)
4. Add GoogleService-Info.plist to project
5. Configure push notification capability
6. Configure Sign in with Apple capability
7. Add StoreKit Configuration file for IAP testing
8. Test on iPhone XS Max simulator
9. Test on iPad Pro 13-inch (M4) simulator
10. Verify no secrets in source code
11. Push to GitHub repository
12. Deploy policy pages to GitHub Pages
13. Submit to App Store Connect
