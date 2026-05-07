import SwiftUI
import SwiftData

@main
struct QuitPactApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                MainTabView()
            } else {
                NavigationStack {
                    WelcomeView(hasCompletedOnboarding: $hasCompletedOnboarding)
                }
            }
        }
        .modelContainer(for: [QuitJourney.self, CravingLog.self, Milestone.self, RelapseRecord.self])
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "flame.fill")
                }
                .tag(0)
            PackView()
                .tabItem {
                    Label("Pack", systemImage: "person.2.fill")
                }
                .tag(1)
            CravingSOSView()
                .tabItem {
                    Label("SOS", systemImage: "bell.badge.fill")
                }
                .tag(2)
            ChallengesView()
                .tabItem {
                    Label("Challenges", systemImage: "trophy.fill")
                }
                .tag(3)
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(4)
        }
        .tint(Color.quitGreen)
    }
}
