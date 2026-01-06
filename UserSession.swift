import SwiftUI
import Combine

final class UserSession: ObservableObject {

    @Published var isLoggedIn: Bool = false
    @Published var name: String = "Guest"
    @Published var email: String = ""

    func login(name: String, email: String) {
        self.name = name
        self.email = email
        self.isLoggedIn = true
    }

    func logout() {
        name = "Guest"
        email = ""
        isLoggedIn = false
    }
}

