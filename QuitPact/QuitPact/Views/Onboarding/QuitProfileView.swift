import SwiftUI
import SwiftData

struct QuitProfileView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var cigarettesPerDay: Double = 20
    @State private var pricePerPack = 8.0
    @State private var cigarettesPerPack: Double = 20
    @State private var quitDate = Date()
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        VStack(spacing: 24) {
            Text("Your Quit Profile")
                .font(.largeTitle.bold())

            Text("Help us track your progress")
                .foregroundStyle(.secondary)

            VStack(spacing: 20) {
                VStack(alignment: .leading) {
                    Text("When did you quit?")
                        .font(.subheadline.weight(.medium))
                    DatePicker("", selection: $quitDate, displayedComponents: .date)
                        .labelsHidden()
                }

                VStack(alignment: .leading) {
                    Text("Cigarettes per day: \(Int(cigarettesPerDay))")
                        .font(.subheadline.weight(.medium))
                    Slider(value: $cigarettesPerDay, in: 1...60, step: 1)
                        .tint(Color.quitGreen)
                }

                VStack(alignment: .leading) {
                    Text("Price per pack: $\(String(format: "%.2f", pricePerPack))")
                        .font(.subheadline.weight(.medium))
                    Slider(value: $pricePerPack, in: 3...20, step: 0.5)
                        .tint(Color.quitGreen)
                }

                VStack(alignment: .leading) {
                    Text("Cigarettes per pack: \(Int(cigarettesPerPack))")
                        .font(.subheadline.weight(.medium))
                    Slider(value: $cigarettesPerPack, in: 10...40, step: 1)
                        .tint(Color.quitGreen)
                }
            }
            .padding(.horizontal, 32)

            Spacer()

            Button {
                let userId = UserDefaults.standard.string(forKey: "userId") ?? UUID().uuidString
                let journey = QuitJourney(
                    userId: userId,
                    quitDate: quitDate,
                    cigarettesPerDay: Int(cigarettesPerDay),
                    pricePerPack: pricePerPack,
                    cigarettesPerPack: Int(cigarettesPerPack)
                )
                modelContext.insert(journey)
                try? modelContext.save()
                hasCompletedOnboarding = true
            } label: {
                Text("Start My Quit Journey")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.quitGreen)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
        }
        .padding(.top, 40)
    }
}
