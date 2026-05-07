import SwiftUI

struct CravingSOSView: View {
    @State private var cravingIntensity: Double = 5
    @State private var selectedTrigger: String?
    @State private var showSOSConfirmation = false
    @State private var sosSent = false
    @State private var sosManager = CravingSOSManager()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "bell.badge.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.sosRed)

                Text("Having a craving?")
                    .font(.title2.bold())

                Text("Your partners are here for you")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                intensitySlider

                triggerChips

                if sosSent {
                    VStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.quitGreen)
                        Text("SOS Sent!")
                            .font(.title2.bold())
                        Text("Your partners have been notified. Help is on the way.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                } else {
                    Button {
                        showSOSConfirmation = true
                    } label: {
                        Label("Send SOS to Pack", systemImage: "bell.badge.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.sosRed.gradient)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .disabled(sosManager.isSendingSOS)
                    .padding(.horizontal)

                    if sosManager.isSendingSOS {
                        ProgressView()
                    }
                }

                Spacer()

                selfHelpSection
            }
            .padding()
            .navigationBarItems(trailing: Button("Close") { dismiss() })
            .confirmationDialog("Send SOS?", isPresented: $showSOSConfirmation) {
                Button("Send SOS Now", role: .destructive) {
                    Task {
                        try? await sosManager.sendSOS(
                            partnerIds: [],
                            intensity: Int(cravingIntensity),
                            trigger: selectedTrigger
                        )
                        sosSent = true
                    }
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }

    private var intensitySlider: some View {
        VStack(spacing: 8) {
            Text("How strong is the craving?")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)

            HStack {
                Text("Mild")
                    .font(.caption)
                    .foregroundStyle(Color.quitGreen)
                Slider(value: $cravingIntensity, in: 1...10, step: 1)
                    .tint(intensityColor)
                Text("Intense")
                    .font(.caption)
                    .foregroundStyle(Color.sosRed)
            }

            Text("\(Int(cravingIntensity))/10")
                .font(.title.bold())
                .foregroundStyle(intensityColor)
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }

    private var intensityColor: Color {
        switch cravingIntensity {
        case 1...3: return .quitGreen
        case 4...6: return .orange
        default: return .sosRed
        }
    }

    private var triggerChips: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("What triggered it?")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)

            FlowLayout(spacing: 8) {
                ForEach(Constants.Triggers.all, id: \.self) { trigger in
                    Chip(text: trigger, isSelected: selectedTrigger == trigger) {
                        selectedTrigger = selectedTrigger == trigger ? nil : trigger
                    }
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }

    private var selfHelpSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Or try self-help first:")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                SelfHelpButton(icon: "wind", title: "Breathe")
                SelfHelpButton(icon: "gamecontroller", title: "Distract")
                SelfHelpButton(icon: "phone", title: "Quitline")
            }
        }
    }
}

private struct SelfHelpButton: View {
    let icon: String
    let title: String

    var body: some View {
        Button {} label: {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.title3)
                Text(title)
                    .font(.caption)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}
