import SwiftUI

struct ChallengesView: View {
    @State private var challengeManager = GroupChallengeManager()
    @State private var showCreateChallenge = false
    @State private var subscriptionManager = SubscriptionManager()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if subscriptionManager.isProUser {
                        activeChallengesSection
                        createChallengeSection
                    } else {
                        proFeatureLocked
                    }
                }
                .padding()
            }
            .navigationTitle("Challenges")
        }
    }

    private var activeChallengesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Active Challenges")
                .font(.headline)

            if challengeManager.activeChallenges.isEmpty {
                Text("No active challenges")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
            } else {
                ForEach(challengeManager.activeChallenges, id: \.id) { challenge in
                    ChallengeCard(challenge: challenge)
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var createChallengeSection: some View {
        Button {
            showCreateChallenge = true
        } label: {
            Label("Create Challenge", systemImage: "plus.circle.fill")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.quitGreen)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private var proFeatureLocked: some View {
        VStack(spacing: 16) {
            Image(systemName: "lock.fill")
                .font(.system(size: 36))
                .foregroundStyle(.secondary)
            Text("Pro Feature")
                .font(.title2.bold())
            Text("Group challenges are available with QuitPact Pro")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct ChallengeCard: View {
    let challenge: Challenge

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(challenge.type)
                    .font(.subheadline.weight(.medium))
                Text("\(challenge.duration) days")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "trophy.fill")
                .foregroundStyle(Color.warningYellow)
        }
        .padding()
        .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 12))
    }
}
