import SwiftUI

struct AuthView: View {
    @Binding var onboardingStep: Int
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @Binding var hasCompletedOnboarding: Bool

    init(onboardingStep: Binding<Int>, hasCompletedOnboarding: Binding<Bool>? = nil) {
        self._onboardingStep = onboardingStep
        self._hasCompletedOnboarding = hasCompletedOnboarding ?? .constant(false)
    }

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 8) {
                Text("Sign In")
                    .font(.largeTitle.bold())
                Text("Join your quit journey")
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 16) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .autocapitalization(.none)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.password)
            }
            .padding(.horizontal, 32)

            Button {
                signIn()
            } label: {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                } else {
                    Text("Sign In with Email")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .background(Color.quitGreen)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal, 32)

            Text("or")

            Button {
                signIn()
            } label: {
                Label("Sign in with Apple", systemImage: "apple.logo")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray5))
                    .foregroundStyle(.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal, 32)

            Spacer()
        }
        .padding(.top, 60)
        .navigationBarBackButtonHidden(isLoading)
    }

    private func signIn() {
        isLoading = true
        Task {
            try? await Task.sleep(for: .seconds(0.5))
            let userId = UUID().uuidString
            let name = email.components(separatedBy: "@").first ?? "User"
            UserDefaults.standard.set(userId, forKey: "userId")
            UserDefaults.standard.set(name, forKey: "displayName")
            isLoading = false
            onboardingStep = 2
        }
    }
}
