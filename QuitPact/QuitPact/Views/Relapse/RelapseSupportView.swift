import SwiftUI
import SwiftData

struct RelapseSupportView: View {
    let journey: QuitJourney
    @State private var cigarettesSmoked = 1
    @State private var selectedTrigger: String?
    @State private var userNote = ""
    @State private var recoveryManager = RelapseRecoveryManager()
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "heart.circle")
                        .font(.system(size: 48))
                        .foregroundStyle(Color.quitGreen)

                    Text(recoveryManager.recoveryMessage)
                        .font(.title3.weight(.medium))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.quitGreen)

                    Text("It's okay. Let's get back on track.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("How many cigarettes?")
                            .font(.subheadline.weight(.medium))
                        Stepper("\(cigarettesSmoked) cigarette\(cigarettesSmoked > 1 ? "s" : "")", value: $cigarettesSmoked, in: 1...20)
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))

                    VStack(alignment: .leading, spacing: 8) {
                        Text("What triggered it?")
                            .font(.subheadline.weight(.medium))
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

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Anything you want to note?")
                            .font(.subheadline.weight(.medium))
                        TextField("Optional note...", text: $userNote, axis: .vertical)
                            .lineLimit(3...6)
                            .textFieldStyle(.roundedBorder)
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))

                    Button {
                        recoveryManager.handleRelapse(
                            cigarettesSmoked: cigarettesSmoked,
                            trigger: selectedTrigger,
                            context: modelContext
                        )
                        dismiss()
                    } label: {
                        Text("Restart My Journey")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.quitGreen.gradient)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .padding(.horizontal)
                }
                .padding()
            }
            .navigationBarItems(trailing: Button("Close") { dismiss() })
        }
    }
}
