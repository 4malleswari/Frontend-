import SwiftUI

struct ChangePasswordView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var isLoading = false
    @State private var alertMessage = ""
    @State private var showAlert = false

    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [
                    Color.white,
                    Color.gray.opacity(0.55)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Title
                Text("Change Password")
                    .font(.system(size: 18, weight: .semibold))
                    .frame(height: 44)

                VStack(alignment: .leading, spacing: 30) {

                    // Password Rules
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Password Rules")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.orange)

                        rule("Minimum 8 characters")
                        rule("Include letters and numbers")
                        rule("Must not be same as current password")
                    }
                    .padding()
                    .background(Color.orange.opacity(0.12))
                    .cornerRadius(14)

                    // Fields
                    passwordField("Current Password", $currentPassword)
                    passwordField("New Password", $newPassword)
                    passwordField("Confirm New Password", $confirmPassword)

                    // Save Button
                    Button {
                        changePassword()
                    } label: {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Save Changes")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    }
                    .background(Color.orange)
                    .cornerRadius(14)
                    .disabled(isLoading)

                    Spacer()

                    Button("Back") {
                        dismiss()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.black.opacity(0.6), lineWidth: 1)
                    )
                }
                .padding()
            }
        }
        .alert("Message", isPresented: $showAlert) {
            Button("OK") {
                if alertMessage.contains("success") {
                    path.append(AppRoute.profile)
                }
            }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - API CALL
    func changePassword() {

        guard !currentPassword.isEmpty,
              !newPassword.isEmpty,
              !confirmPassword.isEmpty else {
            alertMessage = "All fields are required"
            showAlert = true
            return
        }

        isLoading = true

        let params: [String: Any] = [
            "email": UserDefaults.standard.string(forKey: "user_email") ?? "",
            "current_password": currentPassword,
            "new_password": newPassword,
            "confirm_password": confirmPassword
        ]

        APIHandler.shared.postAPIValues(
            type: ChangePasswordResponse.self,
            apiUrl: ServiceApi.changepassword,
            formData: params
        ) { result in

            DispatchQueue.main.async {
                isLoading = false

                switch result {
                case .success(let response):
                    alertMessage = response.message
                    showAlert = true

                case .failure(let error):
                    alertMessage = error.localizedDescription
                    showAlert = true
                }
            }
        }
    }

    // MARK: - Helpers
    func rule(_ text: String) -> some View {
        Text("• \(text)")
            .font(.system(size: 13))
            .foregroundColor(.gray)
    }

    func passwordField(_ title: String, _ text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.gray)

            SecureField("", text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(14)
        }
    }
}
