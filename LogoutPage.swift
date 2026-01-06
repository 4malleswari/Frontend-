import SwiftUI

struct LogoutPageView: View {
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // White app background
            Color.white
                .ignoresSafeArea()

            // Centered popup card
            VStack(spacing: 18) {

                // Icon
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 60, height: 60)

                    Image(systemName: "arrow.right.square")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.red)
                }
                .padding(.top, 10)

                // Title
                Text("Logout?")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)

                // Description
                Text("Are you sure you want to logout from\nSmart Room Designer?")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)

                // ✅ YES, LOGOUT BUTTON
                Button {
                    path.append(AppRoute.logoutsuccess)
                    // Example:
                    // path.removeLast(path.count)
                } label: {
                    Text("Yes, Logout")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                }
                .padding(.top, 6)

                // ✅ CANCEL BUTTON
                Button {
                    path.append(AppRoute.profile)
                    // Example:
                    // path.removeLast()
                } label: {
                    Text("Cancel")
                        .font(.system(size: 15))
                        .foregroundColor(.white)
                }
            }
            .padding()
            .frame(width: 300)
            .background(Color.black)
            .cornerRadius(22)
            .shadow(radius: 20)
        }
    }
}

#Preview {
    LogoutPageView(path: .constant(NavigationPath()))
}

