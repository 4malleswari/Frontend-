//
//  CreateAccountView.swift
//  Smart Room Designer
//
//  Created by SAIL on 16/12/25.
//

import SwiftUI

struct CreateAccountView: View {

    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""

    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var showError = false
    @State private var showSuccess = false

    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // MARK: - Background
            LinearGradient(
                colors: [
                    Color.cyan.opacity(0.15),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {
                Spacer()

                // MARK: - Card
                VStack(spacing: 22) {

                    // MARK: - Header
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

                        Text("Create Account")
                            .font(.custom("IrishGrover-Regular", size: 28))

                        Text("Start your design journey today.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }

                    // MARK: - Form Fields
                    VStack(alignment: .leading, spacing: 14) {

                        Text("Full Name")
                            .font(.custom("IrishGrover-Regular", size: 16))

                        TextField("John Doe", text: $fullName)
                            .textFieldStyle(CustomFieldStyle())

                        Text("Email")
                            .font(.custom("IrishGrover-Regular", size: 16))

                        TextField("hello@example.com", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .textFieldStyle(CustomFieldStyle())

                        Text("Password")
                            .font(.custom("IrishGrover-Regular", size: 16))

                        SecureField("••••••••", text: $password)
                            .textFieldStyle(CustomFieldStyle())
                    }

                    // MARK: - Create Account Button
                    Button {
                        createAccount()
                    } label: {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Create Account")
                                .font(.custom("IrishGrover-Regular", size: 22))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    }
                    .background(
                        LinearGradient(
                            colors: [Color.black, Color.blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
                    .shadow(color: Color.cyan.opacity(0.6), radius: 10)
                    .disabled(isLoading)

                    // MARK: - Login Redirect
                    HStack(spacing: 4) {
                        Text("Already have an account?")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)

                        Button("Log In") {
                            path.append(AppRoute.login)
                        }
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.orange)
                    }
                }
                .padding(26)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 26))
                .shadow(color: Color.black.opacity(0.1), radius: 20)
                .padding(.horizontal)

                Spacer()
            }
        }
        // ❌ Error Alert
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
        // ✅ Success Alert
        .alert("Success", isPresented: $showSuccess) {
            Button("Login") {
                path.append(AppRoute.login)
            }
        } message: {
            Text("Account created successfully")
        }
    }

    // MARK: - SIGNUP API CALL (FORM-DATA)
    func createAccount() {

        guard !fullName.isEmpty, !email.isEmpty, !password.isEmpty else {
            errorMessage = "All fields are required"
            showError = true
            return
        }

        isLoading = true

        let params: [String: Any] = [
            "full_name": fullName,
            "email": email,
            "password": password
        ]

        APIHandler.shared.postAPIValues(
            type: SignupResponse.self,
            apiUrl: ServiceApi.Signup,
            formData: params
        ) { result in

            DispatchQueue.main.async {
                isLoading = false

                switch result {

                case .success(let response):
                    if response.status == "success" {
                        showSuccess = true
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
}

// MARK: - Custom TextField Style
struct CustomFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
