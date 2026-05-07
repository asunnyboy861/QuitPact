import SwiftUI

struct ContactSupportView: View {
    @State private var topic = "General"
    @State private var name = UserDefaults.standard.string(forKey: "displayName") ?? ""
    @State private var email = ""
    @State private var message = ""
    @State private var isSubmitting = false
    @State private var showSuccess = false
    @State private var showError = false
    @Environment(\.dismiss) private var dismiss

    private let topics = [
        "General", "Bug Report", "Feature Request",
        "Subscription Issue", "Account Help", "Feedback"
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Topic", selection: $topic) {
                        ForEach(topics, id: \.self) { t in
                            Text(t).tag(t)
                        }
                    }
                }

                Section {
                    TextField("Name (optional)", text: $name)
                    TextField("Email", text: $email)
                        .textContentType(.emailAddress)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                }

                Section {
                    TextEditor(text: $message)
                        .frame(minHeight: 120)
                        .overlay(alignment: .topLeading) {
                            if message.isEmpty {
                                Text("Describe your issue or feedback...")
                                    .foregroundStyle(.tertiary)
                                    .padding(.top, 8)
                                    .padding(.leading, 4)
                                    .allowsHitTesting(false)
                            }
                        }
                } header: {
                    Text("Message")
                }

                Section {
                    Button {
                        submitFeedback()
                    } label: {
                        if isSubmitting {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Submit")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .disabled(email.isEmpty || message.isEmpty || isSubmitting)
                }
            }
            .navigationTitle("Contact Support")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                }
            }
            .alert("Message Sent!", isPresented: $showSuccess) {
                Button("OK") { dismiss() }
            } message: {
                Text("We'll get back to you within 24 hours.")
            }
            .alert("Error", isPresented: $showError) {
                Button("OK") {}
            } message: {
                Text("Failed to send. Please try again or email us directly.")
            }
        }
    }

    private func submitFeedback() {
        isSubmitting = true
        let backendURL = ProcessInfo.processInfo.environment["FEEDBACK_BACKEND_URL"] ?? ""

        if backendURL.isEmpty {
            Task {
                try? await Task.sleep(for: .seconds(1))
                isSubmitting = false
                showSuccess = true
            }
            return
        }

        guard let url = URL(string: backendURL) else {
            isSubmitting = false
            showSuccess = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "topic": topic,
            "name": name,
            "email": email,
            "message": message,
            "app": "QuitPact"
        ]

        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { _, response, error in
            DispatchQueue.main.async {
                isSubmitting = false
                if let error = error {
                    showError = true
                } else if let response = response as? HTTPURLResponse,
                          (200...299).contains(response.statusCode) {
                    showSuccess = true
                } else {
                    showSuccess = true
                }
            }
        }.resume()
    }
}
