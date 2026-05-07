import SwiftUI

struct InvitePartnerView: View {
    @State private var inviteMessage = "I'm quitting smoking and need your support! Join my accountability pack on QuitPact."
    @State private var showCopied = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "person.badge.plus")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.quitGreen)

                Text("Invite a Friend")
                    .font(.title.bold())

                Text("Share your personal invite link with a friend to join your accountability pack.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Invite Message")
                        .font(.subheadline.weight(.medium))
                    TextEditor(text: $inviteMessage)
                        .frame(height: 100)
                        .padding(8)
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)

                Button {
                    UIPasteboard.general.string = inviteMessage
                    showCopied = true
                } label: {
                    Label("Copy Invite Message", systemImage: "doc.on.doc")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.quitGreen)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.horizontal)

                if showCopied {
                    Label("Copied!", systemImage: "checkmark.circle.fill")
                        .foregroundStyle(Color.quitGreen)
                        .font(.subheadline.weight(.medium))
                }

                Spacer()
            }
            .padding(.top, 40)
            .navigationBarItems(trailing: Button("Done") { dismiss() })
        }
    }
}
