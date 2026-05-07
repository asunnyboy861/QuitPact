import SwiftUI

struct WelcomeView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var onboardingStep = 0

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "hands.sparkles.fill")
                .font(.system(size: 80))
                .foregroundStyle(Color.quitGreen)

            VStack(spacing: 12) {
                Text("QuitPact")
                    .font(.largeTitle.bold())

                Text("Quit Smoking & Vaping\nwith Friends")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 16) {
                Text("Make a pact with your friends.\nStay accountable. Quit together.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            Spacer()

            VStack(spacing: 12) {
                Button {
                    onboardingStep = 1
                } label: {
                    Text("Get Started")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.quitGreen)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                Button {
                    onboardingStep = 2
                } label: {
                    Text("I already have an account")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
        }
        .navigationDestination(isPresented: Binding(
            get: { onboardingStep == 1 },
            set: { if !$0 { onboardingStep = 0 } }
        )) {
            AuthView(onboardingStep: $onboardingStep)
        }
        .navigationDestination(isPresented: Binding(
            get: { onboardingStep == 2 },
            set: { if !$0 { onboardingStep = 0 } }
        )) {
            QuitProfileView(hasCompletedOnboarding: $hasCompletedOnboarding)
        }
    }
}
