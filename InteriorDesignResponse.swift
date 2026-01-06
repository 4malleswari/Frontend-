import Foundation   // ✅ REQUIRED FOR UUID

// MARK: - API RESPONSE
struct InteriorDesignResponse: Codable {
    let status: String
    let designs: [InteriorDesignItem]
}

// MARK: - INTERIOR DESIGN MODEL
struct InteriorDesignItem: Identifiable, Codable {

    // Backend ID
    let id: Int

    let title: String
    let room_type: String
    let style: String
    let image_url: String

    // ✅ UI-only unique identifier (for SwiftUI)
    let uuid: UUID = UUID()

    // Exclude uuid from API decoding
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case room_type
        case style
        case image_url
    }
}

