import SwiftUI

struct HowToUseScreen: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) private var dismiss

    let steps = [
        "Login to the app securely",
        "Upload your room image from gallery or camera",
        "Choose Paint or Interior Design mode",
        "Enter specific room details and preferences",
        "Select a design style from our collection",
        "Preview the AI-generated result instantly",
        "Save your favorite designs to your gallery"
    ]

    var body: some View {
        ZStack {

            Color.white
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {

                // MARK: - TOP BAR (NO BACK ARROW)
                HStack {
                    Spacer()

                    Text("How to Use")
                        .font(.system(size: 18, weight: .semibold))

                    Spacer()
                }
                .padding(.horizontal)
                .frame(height: 44)

                // MARK: - CONTENT
                VStack(alignment: .leading, spacing: 10) {

                    Text("Smart Room Designer")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.orange)

                    Text("Follow these simple steps to transform your space.")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .padding(.bottom, 12)

                    VStack(spacing: 22) {
                        ForEach(steps.indices, id: \.self) { index in
                            stepRow(
                                number: index + 1,
                                text: steps[index],
                                isLast: index == steps.count - 1
                            )
                        }
                    }

                    Spacer()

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
                }
                .padding()
            }
        }
    }

    // MARK: - Step Row
    func stepRow(number: Int, text: String, isLast: Bool) -> some View {
        HStack(alignment: .top, spacing: 14) {

            VStack(spacing: 0) {
                Text("\(number)")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.orange)
                    .frame(width: 30, height: 30)
                    .overlay(
                        Circle().stroke(Color.orange, lineWidth: 1.5)
                    )

                if !isLast {
                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 1, height: 36)
                }
            }

            Text(text)
                .font(.system(size: 15))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.3))
                )
        }
    }
}
