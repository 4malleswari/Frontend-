struct GetProfileResponse: Codable {
    let status: String
    let user: ProfileUser
}

struct ProfileUser: Codable {
    let full_name: String
    let email: String
}
