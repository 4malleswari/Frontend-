struct LoginResponse: Codable {
    let status: String
    let message: String
    let session_id: String?
    let user: User?
}

struct User: Codable {
    let id: Int
    let email: String

    // ✅ OPTIONAL NAME (SAFE)
    let name: String?
}

