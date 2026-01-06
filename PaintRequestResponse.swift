struct PaintRequestResponse: Codable {
    let status: String
    let message: String
    let request_id: Int?
}
