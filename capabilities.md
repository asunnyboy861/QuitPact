# Capabilities Configuration

## Analysis
Based on operation guide analysis, the following capabilities are required:

- **Push Notifications**: SOS craving alerts to partners, milestone notifications
- **Sign in with Apple**: Firebase Auth integration for Apple ID sign-in
- **Background Modes**: Remote notifications for FCM push delivery
- **In-App Purchase**: Subscription model (Pro Monthly $3.99, Pro Yearly $24.99)
- **iCloud / CloudKit**: Not needed (using Firebase Firestore for social data, SwiftData for local)

## Auto-Configured Capabilities

| Capability | Status | Method |
|------------|--------|--------|
| Push Notifications | ✅ Configured | Xcode project settings |
| Background Modes (Remote Notifications) | ✅ Configured | Xcode project settings |
| Sign in with Apple | ✅ Configured | Xcode project settings |
| In-App Purchase | ✅ Configured | Xcode project settings |

## Manual Configuration Required

| Capability | Status | Steps |
|------------|--------|-------|
| Firebase Project Setup | ⏳ Pending | 1. Create Firebase project at console.firebase.google.com 2. Add iOS app with bundle ID com.zzoutuo.QuitPact 3. Download GoogleService-Info.plist 4. Add to Xcode project 5. Enable Authentication (Apple, Google, Email) 6. Enable Cloud Firestore 7. Enable Cloud Messaging |
| APNs Certificate | ⏳ Pending | 1. Generate APNs key in Apple Developer Portal 2. Upload to Firebase Cloud Messaging settings |
| StoreKit Configuration | ⏳ Pending | 1. Create StoreKit Configuration file in Xcode 2. Add subscription products: com.zzoutuo.QuitPact.pro.monthly ($3.99) and com.zzoutuo.QuitPact.pro.yearly ($24.99) |
| App Store Connect Subscriptions | ⏳ Pending | 1. Create app record in App Store Connect 2. Create subscription group "QuitPact Premium" 3. Add monthly and yearly subscription products |

## No Configuration Needed

- **HealthKit**: Not required (health timeline uses calculated data, not HealthKit)
- **Camera/Photo Library**: Not required (profile photos handled via Firebase Storage)
- **Location Services**: Not required
- **Apple Watch**: Deferred to later version (Watch target not in initial build)
- **Siri**: Not required
- **iCloud/CloudKit**: Not required (using Firestore for cloud sync)

## Verification
- Build succeeded after configuration: ⏳ Pending (will verify after code generation)
- All entitlements correct: ⏳ Pending
