import SwiftUI

enum AppRoute: Hashable {

    case secondpageView
    case login
    case createaccount
    case design
    case paintdetails
    case interiordetails
    case saveddesigns
    case profile
    case paintdesigns(requestId: Int)
    case interiordesigns
    case savedpaintpreview
    case savedinteriorpreview
    case editprofile
    case changepassword
    case settings
    case termsandconditions
    case howtouse
    case privacypolicy
    case logoutpage
    case logoutsuccess
    case productlinks
}

struct MainNavigationView: View {

    @State private var path = NavigationPath()

    @StateObject private var savedPaintStore = SavedPaintStore()
    @StateObject private var savedInteriorStore = SavedInteriorStore()
    @StateObject private var userSession = UserSession()

    var body: some View {
        NavigationStack(path: $path) {

            GetStartView(path: $path)
                .environmentObject(userSession)
                .environmentObject(savedPaintStore)
                .environmentObject(savedInteriorStore)

                // 🔥 GLOBAL BACK ARROW REMOVAL
                .navigationBarBackButtonHidden(true)
                .toolbar(.hidden, for: .navigationBar)

                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .secondpageView:
                        secondpageView(path: $path)

                    case .login:
                        LoginView(path: $path)
                            .environmentObject(userSession)

                    case .createaccount:
                        CreateAccountView(path: $path)

                    case .design:
                        DesignCategoryView(path: $path)

                    case .paintdetails:
                        PaintDetailsView(path: $path)

                    case .interiordetails:
                        InteriorDetailsView(path: $path)

                    case .saveddesigns:
                        SavedDesignsView(path: $path)

                    case .profile:
                        ProfileView(path: $path)
                            .environmentObject(userSession)

                    case let .paintdesigns(_):
                        PaintDesignView(path: $path)
                            .environmentObject(savedPaintStore)

                    case .savedpaintpreview:
                        SavedPaintPreviewView(path: $path)
                            .environmentObject(savedPaintStore)

                    case .interiordesigns:
                        InteriorDesignView(path: $path)
                            .environmentObject(savedInteriorStore)

                    case .savedinteriorpreview:
                        SavedInteriorPreviewView(path: $path)
                            .environmentObject(savedInteriorStore)

                    case .editprofile:
                        EditProfileView(path: $path)
                            .environmentObject(userSession)

                    case .changepassword:
                        ChangePasswordView(path: $path)

                    case .settings:
                        SettingsView(path: $path)
                            .environmentObject(userSession)

                    case .termsandconditions:
                        TermsAndConditionsView(path: $path)

                    case .howtouse:
                        HowToUseScreen(path: $path)

                    case .privacypolicy:
                        PrivacyPolicyScreen(path: $path)

                    case .logoutpage:
                        LogoutPageView(path: $path)
                            .environmentObject(userSession)

                    case .logoutsuccess:
                        LogoutSuccessView(path: $path)

                    case .productlinks:
                        ProductLinksView()
                    }
                }
        }
    }
}
