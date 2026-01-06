import SwiftUI

struct ProfileView: View {

    @EnvironmentObject var userSession: UserSession
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // Background
            LinearGradient(
                colors: [Color.white, Color.gray.opacity(0.35)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {

                // MARK: - Profile Header (CENTERED)
                VStack(spacing: 14) {

                    // Profile Avatar (CENTER ONLY)
                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 100, height: 100)
                            .shadow(radius: 6)

                        Image(systemName: "person.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.orange)
                    }

                    // Name
                    Text(userSession.name)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.black)

                    // Email
                    Text(userSession.email)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)

                    Divider()
                        .padding(.top, 8)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 26)
                        .fill(Color.white)
                )
                .padding(.horizontal)
                .padding(.top, 24)

                // MARK: - Options
                VStack(spacing: 14) {

                    profileOption(
                        icon: "pencil",
                        iconColor: .orange,
                        title: "Edit Profile"
                    ) {
                        path.append(AppRoute.editprofile)
                    }

                    profileOption(
                        icon: "key.fill",
                        iconColor: .green,
                        title: "Change Password"
                    ) {
                        path.append(AppRoute.changepassword)
                    }

                    profileOption(
                        icon: "gearshape.fill",
                        iconColor: .black,
                        title: "Settings"
                    ) {
                        path.append(AppRoute.settings)
                    }
                }
                .padding(.horizontal)

                // MARK: - Logout
                Button {
                    userSession.logout()
                    path.append(AppRoute.logoutpage)
                } label: {
                    Text("Logout")
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal)

                Spacer()
            }
        }
    }

    // MARK: - Reusable Row
    func profileOption(
        icon: String,
        iconColor: Color,
        title: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {

                Image(systemName: icon)
                    .foregroundColor(iconColor)
                    .frame(width: 36, height: 36)
                    .background(iconColor.opacity(0.15))
                    .cornerRadius(8)

                Text(title)
                    .foregroundColor(.black)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(14)
            .shadow(color: Color.black.opacity(0.05), radius: 4)
        }
    }
}

