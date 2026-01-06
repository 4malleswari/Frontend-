import SwiftUI

struct SavedDesignsView: View {

    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // MARK: - Background (same as image)
            ZStack {
                Color(red: 0.12, green: 0.78, blue: 0.38)
                    .ignoresSafeArea()

                RadialGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.22, green: 0.9, blue: 0.48),
                        Color(red: 0.12, green: 0.78, blue: 0.38)
                    ]),
                    center: .center,
                    startRadius: 50,
                    endRadius: 500
                )
                .ignoresSafeArea()

                RadialGradient(
                    gradient: Gradient(colors: [
                        Color.clear,
                        Color.black.opacity(0.25)
                    ]),
                    center: .center,
                    startRadius: 300,
                    endRadius: 700
                )
                .ignoresSafeArea()
            }

            VStack(spacing: 40) {

                Spacer()

                Text("Saved\nDesigns")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                VStack(spacing: 28) {

                    // 🖌 Paint Design Button
                    mainButton(
                        title: "Paint Design",
                        icon: "paintpalette.fill"
                    ) {
                        path.append(AppRoute.savedpaintpreview)
                    }

                    // 🛋 Interior Design Button
                    mainButton(
                        title: "Interior Design",
                        icon: "square.grid.2x2.fill"
                    ) {
                        path.append(AppRoute.savedinteriorpreview)
                    }
                }

                Spacer()

                // Back Button
                Button {
                    path.append(AppRoute.design)
                } label: {
                    Text("Back")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 36)
                        .padding(.vertical, 12)
                        .background(Color.black.opacity(0.9))
                        .cornerRadius(30)
                        .shadow(radius: 8)
                }

                Spacer()
            }
        }
    }

    // MARK: - Reusable Button
    func mainButton(
        title: String,
        icon: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)

                Spacer()

                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 22)
            .background(Color.black.opacity(0.9))
            .cornerRadius(40)
            .shadow(color: Color.black.opacity(0.35), radius: 12, y: 6)
        }
        .padding(.horizontal, 24)
    }
}

