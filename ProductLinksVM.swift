import Foundation
import Combine

class ProductLinksVM: ObservableObject {

    @Published var products: [ProductLinkItem] = []
    @Published var budget: Double = 30000
    @Published var isLoading = false
    @Published var errorMessage: String?

    func fetchProducts() {

        let roundedBudget = Int(budget / 500) * 500

        isLoading = true
        errorMessage = nil
        products.removeAll()

        APIHandler.shared.postAPIValues(
            type: BudgetProductsResponse.self,
            apiUrl: ServiceApi.productlinks,
            formData: ["budget": roundedBudget]
        ) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false

                switch result {
                case .success(let response):
                    self?.products = response.products
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

