import SwiftUI
import StoreKit

struct SubscriptionView: View {
    @State private var subscriptionManager = SubscriptionManager()
    @State private var selectedPlan: PlanType = .yearly
    @Environment(\.dismiss) private var dismiss

    enum PlanType {
        case monthly, yearly
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(Color.warningYellow)

                    Text("QuitPact Pro")
                        .font(.largeTitle.bold())

                    Text("Unlock your full quitting potential")
                        .foregroundStyle(.secondary)

                    VStack(spacing: 12) {
                        FeatureRow(icon: "person.2.fill", title: "Unlimited Partners", desc: "No limit on accountability partners")
                        FeatureRow(icon: "bell.badge.fill", title: "SOS Craving Button", desc: "Instant partner alerts when cravings hit")
                        FeatureRow(icon: "trophy.fill", title: "Group Challenges", desc: "Compete with your pack")
                        FeatureRow(icon: "chart.bar.fill", title: "Danger Day Prediction", desc: "AI-powered relapse risk alerts")
                        FeatureRow(icon: "message.fill", title: "Partner Chat", desc: "Encourage each other in real-time")
                        FeatureRow(icon: "applewatch", title: "Apple Watch App", desc: "Quick SOS from your wrist")
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                    planPicker

                    subscribeButton

                    restoreButton

                    Text("7-day free trial • Cancel anytime")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationBarItems(trailing: Button("Close") { dismiss() })
        }
    }

    private var planPicker: some View {
        HStack(spacing: 12) {
            PlanCard(
                title: "Monthly",
                price: subscriptionManager.monthlyProduct?.displayPrice ?? "$3.99",
                isSelected: selectedPlan == .monthly,
                savings: nil
            ) { selectedPlan = .monthly }

            PlanCard(
                title: "Yearly",
                price: subscriptionManager.yearlyProduct?.displayPrice ?? "$24.99",
                isSelected: selectedPlan == .yearly,
                savings: subscriptionManager.yearlySavingsPercent > 0 ? "Save \(subscriptionManager.yearlySavingsPercent)%" : nil
            ) { selectedPlan = .yearly }
        }
    }

    private var subscribeButton: some View {
        Button {
            Task {
                let product = selectedPlan == .monthly
                    ? subscriptionManager.monthlyProduct
                    : subscriptionManager.yearlyProduct
                if let product {
                    try? await subscriptionManager.purchase(product)
                    dismiss()
                }
            }
        } label: {
            Text("Start Free Trial")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.quitGreen.gradient)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private var restoreButton: some View {
        Button {
            Task {
                await subscriptionManager.restorePurchases()
            }
        } label: {
            Text("Restore Purchases")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

private struct FeatureRow: View {
    let icon: String
    let title: String
    let desc: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(Color.quitGreen)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                Text(desc)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct PlanCard: View {
    let title: String
    let price: String
    let isSelected: Bool
    let savings: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                if let savings {
                    Text(savings)
                        .font(.caption2.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.quitGreen)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
                Text(title)
                    .font(.subheadline.weight(.medium))
                Text(price)
                    .font(.title2.bold())
                Text(title == "Yearly" ? "/year" : "/month")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(isSelected ? Color.quitGreen.opacity(0.15) : Color(.systemGray6))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? Color.quitGreen : Color.clear, lineWidth: 2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}
