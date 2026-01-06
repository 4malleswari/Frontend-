import SwiftUI

struct DesignCategoryView: View {
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // MARK: - Background Gradient
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.40, blue: 0.70),
                    Color(red: 0.55, green: 0.25, blue: 0.85)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {

                // MARK: - Header
                VStack(spacing: 8) {
                    Text("Smart Room\nDesigner")
                        .font(.custom("IrishGrover-Regular", size: 34))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text("Choose a design category")
                        .font(.custom("IrishGrover-Regular", size: 20))
                        .foregroundColor(.white)
                }
                .padding(.top, 30)

                // MARK: - Category Cards (ALL BUTTONS)
                VStack(spacing: 18) {

                    Button {
                        path.append(AppRoute.paintdetails)
                        
                    } label: {
                        categoryCard(
                            icon: "paintpalette.fill",
                            iconBG: Color.purple,
                            title: "Paint Theme",
                            subtitle: "Choose paint styles, colours and matching options"
                        )
                    }

                    Button {
                        path.append(AppRoute.interiordetails)
                    } label: {
                        categoryCard(
                            icon: "sofa.fill",
                            iconBG: Color.blue,
                            title: "Interior Design",
                            subtitle: "Customize room décor, layout, and furniture style"
                        )
                    }

                    Button {
                        path.append(AppRoute.saveddesigns)
                    } label: {
                        categoryCard(
                            icon: "checkmark",
                            iconBG: Color.orange,
                            title: "Saved Designs",
                            subtitle: "View your previously saved room designs"
                        )
                    }
                }
                .padding(.horizontal)

                Spacer()

                // MARK: - Profile Button
                Button {
                    path.append(AppRoute.profile)
                    
                } label: {
                    HStack(spacing: 12) {
                        Text("Profile")
                            .font(.custom("IrishGrover-Regular", size: 22))
                            .foregroundColor(.white)

                        Image(systemName: "person")
                            .foregroundColor(.black)
                            .padding(10)
                            .background(Color.white)
                            .clipShape(Circle())
                    }
                    .padding(.horizontal, 26)
                    .padding(.vertical, 14)
                    .background(Color.black.opacity(0.9))
                    .clipShape(Capsule())
                }
                .padding(.bottom, 20)
            }
        }
    }

    // MARK: - Category Card UI
    func categoryCard(
        icon: String,
        iconBG: Color,
        title: String,
        subtitle: String
    ) -> some View {

        HStack(spacing: 16) {

            ZStack {
                iconBG
                Image(systemName: icon)
                    .foregroundColor(.white)
                    .font(.system(size: 22, weight: .bold))
            }
            .frame(width: 56, height: 56)
            .cornerRadius(16)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.custom("IrishGrover-Regular", size: 20))
                    .foregroundColor(.black)

                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(26)
        .shadow(color: Color.black.opacity(0.25), radius: 12)
    }
}
