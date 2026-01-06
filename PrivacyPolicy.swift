import SwiftUI

struct PrivacyPolicyScreen: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {

            Color.white
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: - Top Bar (NO BACK ARROW)
                HStack {
                    Spacer()

                    Text("Privacy Policy")
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()
                }
                .padding(.horizontal)
                .frame(height: 44)

                // MARK: - Content
                ScrollView {
                    VStack(spacing: 22) {

                        // Shield Icon
                        Circle()
                            .fill(Color.gray.opacity(0.15))
                            .frame(width: 64, height: 64)
                            .overlay(
                                Image(systemName: "shield")
                                    .font(.system(size: 28))
                                    .foregroundColor(.green)
                            )
                            .padding(.top, 12)

                        // Heading
                        Text("Your Privacy Matters")
                            .font(.system(size: 20, weight: .bold))

                        Text("We're committed to protecting your personal information and room images.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        Divider()

                        // Sections
                        policySection(
                            number: 1,
                            title: "Information We Collect",
                            body: "We collect information you provide directly, including your name, email address, and room images you upload. We also collect device information, usage data, and analytics to improve our service."
                        )

                        policySection(
                            number: 2,
                            title: "How We Use Your Data",
                            body: "Your room images are processed by our AI to generate design suggestions. We use your email for account management and service updates. We never sell your personal data to third parties."
                        )

                        policySection(
                            number: 3,
                            title: "Image Storage & Security",
                            body: "Uploaded room images are encrypted and stored securely on our servers. Images are automatically deleted after 90 days unless saved to your gallery. We use industry-standard security measures to protect your data."
                        )

                        policySection(
                            number: 4,
                            title: "Third-Party Services",
                            body: "We use trusted third-party services for analytics, cloud storage, and payment processing. These partners are bound by strict confidentiality agreements."
                        )

                        policySection(
                            number: 5,
                            title: "Your Rights & Control",
                            body: "You can access, download, or delete your data at any time through your account settings. You may opt out of marketing communications."
                        )

                        policySection(
                            number: 6,
                            title: "Data Retention",
                            body: "Account data is retained while your account is active. Upon account deletion, all personal data is permanently removed within 30 days."
                        )

                        policySection(
                            number: 7,
                            title: "Children's Privacy",
                            body: "Our service is not intended for users under 13 years of age. We do not knowingly collect personal information from children."
                        )

                        policySection(
                            number: 8,
                            title: "Changes to This Policy",
                            body: "We may update this privacy policy periodically. Continued use of the service after changes constitutes acceptance of the updated policy."
                        )

                        // Footer Card
                        VStack(spacing: 6) {
                            Text("Last updated: January 15, 2024")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)

                            Text("Questions? Contact us at\nprivacy@smartroomdesigner.com")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.12))
                        .cornerRadius(12)
                        .padding(.top, 10)
                    }
                    .padding()
                }

                // MARK: - Bottom Button
                Button {
                    dismiss()
                } label: {
                    Text("Back to Settings")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.56, green: 0.62, blue: 0.50))
                        .cornerRadius(12)
                }
                .padding()
            }
        }
    }

    // MARK: - Policy Section Builder
    func policySection(number: Int, title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 10) {
                Text("\(number)")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.gray)
                    .frame(width: 24, height: 24)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.system(size: 15, weight: .semibold))

                    Text(body)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                }
            }
            Divider()
        }
    }
}
