import SwiftUI

struct EditProfileView: View {

    @EnvironmentObject var userSession: UserSession
    @Binding var path: NavigationPath

    @State private var fullName = ""
    @State private var email = ""

    @State private var isLoading = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color.white, Color.gray.opacity(0.45)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 28) {

                    // Avatar
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 120, height: 120)
                        .overlay(
                            Image(systemName: "person.fill")
                                .font(.system(size: 44))
                                .foregroundColor(.orange)
                        )
                        .padding(.top, 40)

                    VStack(alignment: .leading, spacing: 20) {

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Full Name")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            TextField("", text: $fullName)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(14)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Email Address")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            TextField("", text: $email)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(14)
                        }
                    }
                    .padding(.horizontal)

                    Button {
                        updateProfile()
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
                    .padding(.horizontal)

                    Button {
                        path.append(AppRoute.profile)
                    } label: {
                        Text("Cancel")
                            .foregroundColor(.orange)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.orange, lineWidth: 1.5)
                            )
                    }
                    .padding(.horizontal)
                }
            }
        }
        .onAppear {
            // ✅ CORRECT (NO $)
            fullName = userSession.name
            email = userSession.email
        }
        .alert("Message", isPresented: $showAlert) {
            Button("OK") {
                if alertMessage == "success" {
                    path.append(AppRoute.profile)
                }
            }
        } message: {
            Text(alertMessage == "success"
                 ? "Profile updated successfully"
                 : alertMessage)
        }
    }

    // MARK: - API CALL
    func updateProfile() {

        isLoading = true

        let params: [String: Any] = [
            "full_name": fullName,
            "email": email
        ]

        APIHandler.shared.postAPIValues(
            type: EditProfileResponse.self,
            apiUrl: ServiceApi.editprofile,
            formData: params
        ) { result in

            DispatchQueue.main.async {
                isLoading = false

                switch result {

                case .success(let response):
                    if response.status == "success" {

                        // ✅ UPDATE SESSION
                        userSession.name = fullName
                        userSession.email = email

                        alertMessage = "success"
                        showAlert = true
                    } else {
                        alertMessage = response.message
                        showAlert = true
                    }

                case .failure(let error):
                    alertMessage = error.localizedDescription
                    showAlert = true
                }
            }
        }
    }
}

