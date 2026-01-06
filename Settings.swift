import SwiftUI

// MARK: - SETTINGS VIEW (NO NAVIGATION)
struct SettingsView: View {

    @State private var notificationsEnabled: Bool = true
    @Binding var path: NavigationPath

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            // MARK: - Header
            Text("Settings")
                .font(.system(size: 20, weight: .semibold))
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.bottom, 10)

            // MARK: - Support
            Text("Support")
                .font(.system(size: 13))
                .foregroundColor(.gray)

            VStack(spacing: 16) {

                Button {
                    path.append(AppRoute.termsandconditions)
                } label: {
                    blackCard(icon: "doc.text", title: "Terms & Conditions")
                }

                Button {
                    path.append(AppRoute.howtouse)
                } label: {
                    blackCard(icon: "book.closed", title: "How to Use App")
                }

                Button {
                    path.append(AppRoute.privacypolicy)
                } label: {
                    blackCard(icon: "lock", title: "Privacy Policy")
                }
            }

            // MARK: - Preferences
            Text("Preferences")
                .font(.system(size: 13))
                .foregroundColor(.gray)
                .padding(.top, 20)

            // 🔔 Notifications Toggle
            HStack {
                Image(systemName: "bell")
                    .frame(width: 34, height: 34)
                    .background(Color.gray.opacity(0.12))
                    .cornerRadius(8)

                Text("Notifications")
                    .font(.system(size: 16))

                Spacer()

                Toggle("", isOn: $notificationsEnabled)
                    .labelsHidden()
                    .tint(.orange)
            }

            // 🌍 Language
            Button {
                print("Language tapped")
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "globe")
                        .frame(width: 34, height: 34)
                        .background(Color.gray.opacity(0.12))
                        .cornerRadius(8)

                    Text("Language")
                        .font(.system(size: 16))
                        .foregroundColor(.black)

                    Spacer()

                    Text("English")
                        .foregroundColor(.gray)
                }
            }

            Spacer()
        }
        .padding()
    }

    // MARK: - Black Card
    func blackCard(icon: String, title: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.white)
                .font(.system(size: 20))

            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 16, weight: .medium))

            Spacer()
        }
        .padding()
        .background(Color.black)
        .cornerRadius(14)
    }
}


