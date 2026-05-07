import SwiftUI
import SwiftData

struct SettingsView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var subscriptionManager = SubscriptionManager()
    @State private var showSubscription = false
    @State private var showContactSupport = false
    @State private var displayName = UserDefaults.standard.string(forKey: "displayName") ?? "User"
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        NavigationStack {
            List {
                profileSection
                subscriptionSection
                healthTimelineSection
                supportSection
                dangerZoneSection
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showSubscription) {
                SubscriptionView()
            }
            .sheet(isPresented: $showContactSupport) {
                ContactSupportView()
            }
        }
    }

    private var profileSection: some View {
        Section {
            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.title2)
                    .foregroundStyle(Color.quitGreen)
                VStack(alignment: .leading) {
                    Text(displayName)
                        .font(.subheadline.weight(.medium))
                    Text(subscriptionManager.isProUser ? "Pro Plan" : "Free Plan")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        } header: {
            Text("Profile")
        }
    }

    private var subscriptionSection: some View {
        Section {
            if subscriptionManager.isProUser {
                Label("QuitPact Pro", systemImage: "crown.fill")
                    .foregroundStyle(Color.warningYellow)
            } else {
                Button {
                    showSubscription = true
                } label: {
                    Label("Upgrade to Pro", systemImage: "crown")
                        .foregroundStyle(Color.quitGreen)
                }
            }
            if subscriptionManager.isProUser {
                Button {
                    Task { await subscriptionManager.restorePurchases() }
                } label: {
                    Text("Restore Purchases")
                }
            }
        } header: {
            Text("Subscription")
        }
    }

    private var healthTimelineSection: some View {
        Section {
            ForEach(Constants.HealthTimeline.allCases, id: \.title) { milestone in
                HStack {
                    VStack(alignment: .leading) {
                        Text(milestone.title)
                            .font(.subheadline.weight(.medium))
                        Text(milestone.description)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Color.quitGreen)
                }
            }
        } header: {
            Text("Health Recovery Timeline")
        }
    }

    private var supportSection: some View {
        Section {
            Button {
                showContactSupport = true
            } label: {
                Label("Contact Support", systemImage: "envelope.fill")
            }
            Link("Support Page", destination: URL(string: Constants.supportURL)!)
            Link("Privacy Policy", destination: URL(string: Constants.privacyURL)!)
            Link("Terms of Use", destination: URL(string: Constants.termsURL)!)
        } header: {
            Text("Support & Legal")
        }
    }

    private var dangerZoneSection: some View {
        Section {
            Button("Reset Journey", role: .destructive) {
                let descriptor = FetchDescriptor<QuitJourney>()
                if let journeys = try? modelContext.fetch(descriptor) {
                    for journey in journeys {
                        modelContext.delete(journey)
                    }
                    try? modelContext.save()
                }
                hasCompletedOnboarding = false
            }
        } header: {
            Text("Danger Zone")
        }
    }
}
