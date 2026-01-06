import Foundation

// MARK: - API RESPONSE
struct BudgetProductsResponse: Codable {
    let status: String
    let roomType: String
    let userBudget: Int
    let totalProducts: Int
    let products: [ProductLinkItem]

    enum CodingKeys: String, CodingKey {
        case status
        case roomType = "room_type"
        case userBudget = "user_budget"
        case totalProducts = "total_products"
        case products
    }
}

// MARK: - PRODUCT MODEL
struct ProductLinkItem: Identifiable, Codable {

    let id: Int
    let productName: String
    let category: String
    let price: Int
    let productURL: String
    let imageURL: String

    enum CodingKeys: String, CodingKey {
        case id
        case productName = "product_name"
        case category
        case price
        case productURL = "product_url"
        case imageURL = "image_url"
    }
}

