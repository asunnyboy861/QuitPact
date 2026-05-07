import SwiftUI

struct ProfileSetupView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var displayName = ""
    @State private var selectedAvatar = "person.fill"

    private let avatars = ["person.fill", "heart.fill", "flame.fill", "star.fill", "bolt.fill", "leaf.fill"]

    var body: some View {
        VStack(spacing: 32) {
            Text("Set Up Your Profile")
                .font(.largeTitle.bold())

            VStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color.quitGreen.opacity(0.2))
                        .frame(width: 100, height: 100)

                    Image(systemName: selectedAvatar)
                        .font(.system(size: 44))
                        .foregroundStyle(Color.quitGreen)
                }

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 12) {
                    ForEach(avatars, id: \.self) { avatar in
                        Button {
                            selectedAvatar = avatar
                        } label: {
                            Image(systemName: avatar)
                                .font(.title2)
                                .foregroundStyle(selectedAvatar == avatar ? Color.quitGreen : .secondary)
                                .frame(width: 44, height: 44)
                                .background(selectedAvatar == avatar ? Color.quitGreen.opacity(0.2) : Color.clear)
                                .clipShape(Circle())
                        }
                    }
                }
                .padding(.horizontal)
            }

            TextField("Display Name", text: $displayName)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 32)

            Spacer()

            Button {
                UserDefaults.standard.set(displayName.isEmpty ? "User" : displayName, forKey: "displayName")
                hasCompletedOnboarding = true
            } label: {
                Text("Continue")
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
        .padding(.top, 60)
    }
}
