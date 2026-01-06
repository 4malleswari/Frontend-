import SwiftUI

struct LogoutSuccessView: View {
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // Background Gradient
            LinearGradient(
                colors: [
                    Color.gray.opacity(0.6),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 40) {

                Spacer()

                // Title
                Text("Logout\nSuccessfully")
                    .font(.custom("TimesNewRomanPS-BoldMT", size: 34))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black)

                Spacer()

                // ✅ CREATE ACCOUNT BUTTON
                Button {
                    path.append(AppRoute.createaccount)
                    // Example:
                    // path.append(AppRoute.signup)
                } label: {
                    Text("Create Account")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            Color(red: 18/255, green: 34/255, blue: 51/255)
                        )
                        .cornerRadius(40)
                        .shadow(color: Color.cyan.opacity(0.5), radius: 12, y: 6)
                }
                .padding(.horizontal, 32)

                // ✅ LOGIN BUTTON
                Button {
                    path.append(AppRoute.login)
                    // Example:
                    // path.append(AppRoute.login)
                } label: {
                    Text("Log In")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            Color(red: 45/255, green: 55/255, blue: 72/255)
                        )
                        .cornerRadius(40)
                }
                .padding(.horizontal, 32)

                Spacer()
            }
        }
    }
}

#Preview {
    LogoutSuccessView(path: .constant(NavigationPath()))
}

