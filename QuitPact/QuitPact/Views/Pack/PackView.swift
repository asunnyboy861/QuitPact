import SwiftUI

struct PackView: View {
    @State private var showInvite = false
    @State private var subscriptionManager = SubscriptionManager()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    yourPackSection
                    pendingRequestsSection
                    inviteSection
                }
                .padding()
            }
            .navigationTitle("Your Pack")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showInvite = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showInvite) {
                InvitePartnerView()
            }
        }
    }

    private var yourPackSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Accountability Partners")
                .font(.headline)

            VStack(spacing: 12) {
                HStack {
                    Image(systemName: "person.circle.fill")
                        .font(.title2)
                        .foregroundStyle(Color.quitGreen)
                    VStack(alignment: .leading) {
                        Text("You")
                            .font(.subheadline.weight(.medium))
                        Text("On your journey")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding()
                .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 12))
            }

            if !subscriptionManager.isProUser {
                VStack(spacing: 8) {
                    Text("Free plan: 1 accountability partner")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("Upgrade to Pro for unlimited partners")
                        .font(.caption)
                        .foregroundStyle(Color.quitGreen)
                }
                .padding()
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var pendingRequestsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Pending Requests")
                .font(.headline)
            Text("No pending requests")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var inviteSection: some View {
        Button {
            showInvite = true
        } label: {
            Label("Invite a Friend", systemImage: "person.badge.plus")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.quitGreen)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}
