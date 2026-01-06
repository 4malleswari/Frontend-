import SwiftUI

struct LoginView: View {

    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var showError = false

    @Binding var path: NavigationPath

    @EnvironmentObject var userSession: UserSession

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [
                    Color.orange.opacity(0.12),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {
                Spacer()

                VStack(spacing: 22) {
                    // ---- UI UNCHANGED ----
                    VStack(spacing: 10) {
                        HStack(spacing: 10) {
                            Image(systemName: "paintbrush")
                                .foregroundColor(.white)
                                .padding(10)
                                .background(
                                    LinearGradient(
                                        colors: [Color.orange, Color.pink],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 12))

                            Text("Smart Room")
                                .font(.custom("IrishGrover-Regular", size: 20))
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.black.opacity(0.75))
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        }

                        Text("Welcome Back!")
                            .font(.custom("IrishGrover-Regular", size: 30))

                        Text("Sign in to continue designing.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }

                    VStack(alignment: .leading, spacing: 14) {

                        Text("Email")
                            .font(.custom("IrishGrover-Regular", size: 16))

                        TextField("hello@example.com", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .textFieldStyle(AuthFieldStyle())

                        Text("Password")
                            .font(.custom("IrishGrover-Regular", size: 16))

                        SecureField("••••••••", text: $password)
                            .textFieldStyle(AuthFieldStyle())
                    }

                    Button {
                        loginUser()
                    } label: {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Log In")
                                .font(.custom("IrishGrover-Regular", size: 22))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    }
                    .background(
                        LinearGradient(
                            colors: [Color.black, Color.blue.opacity(0.9)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
                    .disabled(isLoading)
                }
                .padding(26)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .padding(.horizontal)

                Spacer()
            }
        }
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }

    // MARK: - LOGIN
    func loginUser() {

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Email and password are required"
            showError = true
            return
        }

        isLoading = true

        let params: [String: Any] = [
            "email": email,
            "password": password
        ]

        APIHandler.shared.postAPIValues(
            type: LoginResponse.self,
            apiUrl: ServiceApi.Login,
            formData: params
        ) { result in

            DispatchQueue.main.async {
                isLoading = false

                switch result {

                case .success(let response):
                    if response.status == "success" {

                        // save session
                        UserDefaults.standard.set(response.session_id, forKey: "session_id")
                        UserDefaults.standard.set(response.user?.id, forKey: "user_id")

                        // 🔥 IMPORTANT CHANGE
                        fetchUserProfile()

                        path.append(AppRoute.design)

                    } else {
                        errorMessage = response.message
                        showError = true
                    }

                case .failure(let error):
                    errorMessage = error.localizedDescription
                    showError = true
                }
            }
        }
    }

    // MARK: - FETCH PROFILE FROM DB
    func fetchUserProfile() {

        APIHandler.shared.getAPIValues(
            type: GetProfileResponse.self,
            apiUrl: ServiceApi.getprofile
        ) { result in
            DispatchQueue.main.async {
                if case .success(let res) = result {
                    userSession.name = res.user.full_name   // ✅ NAME FROM CREATE ACCOUNT / EDIT PROFILE
                    userSession.email = res.user.email
                }
            }
        }
    }
}

