import Foundation

// MARK: - API RESPONSE MODEL
struct PaintDesignResponse: Codable {
    let status: String
    let designs: [PaintDesign]
}

// MARK: - PAINT DESIGN MODEL
struct PaintDesign: Identifiable, Codable {

    // 🔹 Backend ID (from API – used for save logic)
    let id: Int

    let title: String
    let room_type: String
    let style: String
    let sunlight_match: String
    let image_url: String

    // 🔥 UI-only unique identifier (for SwiftUI rendering)
    let uuid: UUID = UUID()

    // ✅ Exclude `uuid` from API decoding/encoding
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case room_type
        case style
        case sunlight_match
        case image_url
    }
}

