import SwiftUI

// Keyword -> Array of fallback image URLs (stable selection based on product name hash)
private let images: [String: [String]] = [
    // Decor
    "curtain": [
        "https://images.unsplash.com/photo-1524758631624-e2822e304c36",
        "https://images.unsplash.com/photo-1501004318641-b39e6451bec6"
    ],
    "clock": [
        "https://images.unsplash.com/photo-1503602642458-232111445657",
        "https://images.unsplash.com/photo-1549880338-65ddcdfd017b"
    ],
    "wall art": [
        "https://images.unsplash.com/photo-1549880338-65ddcdfd017b",
        "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f"
    ],
    "photo frame": [
        "https://images.unsplash.com/photo-1549880338-65ddcdfd017b",
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    ],
    "rug": [
        "https://images.unsplash.com/photo-1582582494700-8e05c7a5a5b3",
        "https://images.unsplash.com/photo-1524758631624-e2822e304c36"
    ],
    "carpet": [
        "https://images.unsplash.com/photo-1582582494700-8e05c7a5a5b3",
        "https://images.unsplash.com/photo-1524758631624-e2822e304c36"
    ],
    "plant": [
        "https://images.unsplash.com/photo-1501004318641-b39e6451bec6",
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    ],
    "mirror": [
        "https://images.unsplash.com/photo-1616627451515-cbc80e5ece35",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],

    // Furniture
    "sofa": [
        "https://images.unsplash.com/photo-1586023492125",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],
    "bed": [
        "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],
    "wardrobe": [
        "https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],
    "chair": [
        "https://images.unsplash.com/photo-1503602642458-232111445657",
        "https://images.unsplash.com/photo-1487014679447-9f8336841d58"
    ],
    "pouffe": [
        "https://images.unsplash.com/photo-1503602642458-232111445657",
        "https://images.unsplash.com/photo-1487014679447-9f8336841d58"
    ],
    "table": [
        "https://images.unsplash.com/photo-1549187774-b4e9b0445b06",
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    ],

    // Lighting
    "ceiling light": [
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],
    "led light": [
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4",
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    ],
    "lamp": [
        "https://images.unsplash.com/photo-1505691938895-1758d7feb511",
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    ],

    // Kitchen
    "microwave": [
        "https://images.unsplash.com/photo-1586201375761-83865001e31c",
        "https://images.unsplash.com/photo-1600585154340-be6161a56a0c"
    ],
    "oven": [
        "https://images.unsplash.com/photo-1586201375761-83865001e31c",
        "https://images.unsplash.com/photo-1600585154340-be6161a56a0c"
    ],
    "chimney": [
        "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
        "https://images.unsplash.com/photo-1586201375761-83865001e31c"
    ],
    "kettle": [
        "https://images.unsplash.com/photo-1586201375761-83865001e31c",
        "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    ],
    "cook": [
        "https://images.unsplash.com/photo-1586201375761-83865001e31c"
    ],
    "pan": [
        "https://images.unsplash.com/photo-1586201375761-83865001e31c"
    ],

    // Bathroom
    "toilet": [
        "https://images.unsplash.com/photo-1584622781564-1d987f7333c1",
        "https://images.unsplash.com/photo-1584622650111-993a426fbf0a"
    ],
    "shower": [
        "https://images.unsplash.com/photo-1584622650111-993a426fbf0a",
        "https://images.unsplash.com/photo-1584622781564-1d987f7333c1"
    ],
    "basin": [
        "https://images.unsplash.com/photo-1584622650111-993a426fbf0a"
    ]
]

func imageURLForProduct(_ name: String) -> String {

    let n = name.lowercased()

    // 🟢 DECOR – MOST SPECIFIC FIRST
    if n.contains("curtain") {
        return "https://images.unsplash.com/photo-1524758631624-e2822e304c36"
    }

    if n.contains("wall clock") || n.contains("clock") {
        return "https://images.unsplash.com/photo-1503602642458-232111445657"
    }

    if n.contains("wall art") || n.contains("photo frame") {
        return "https://images.unsplash.com/photo-1549880338-65ddcdfd017b"
    }

    if n.contains("rug") || n.contains("carpet") {
        return "https://images.unsplash.com/photo-1582582494700-8e05c7a5a5b3"
    }

    if n.contains("plant") {
        return "https://images.unsplash.com/photo-1501004318641-b39e6451bec6"
    }

    if n.contains("mirror") {
        return "https://images.unsplash.com/photo-1616627451515-cbc80e5ece35"
    }

    // 🛋️ FURNITURE
    if n.contains("sofa") {
        return "https://images.unsplash.com/photo-1586023492125"
    }

    if n.contains("bed") {
        return "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85"
    }

    if n.contains("wardrobe") {
        return "https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf"
    }

    if n.contains("chair") || n.contains("pouffe") {
        return "https://images.unsplash.com/photo-1503602642458-232111445657"
    }

    if n.contains("table") {
        return "https://images.unsplash.com/photo-1549187774-b4e9b0445b06"
    }

    // 💡 LIGHTING (AFTER CURTAINS!)
    if n.contains("ceiling light") || n.contains("led light") {
        return "https://images.unsplash.com/photo-1519710164239-da123dc03ef4"
    }

    if n.contains("lamp") {
        return "https://images.unsplash.com/photo-1505691938895-1758d7feb511"
    }

    // 🍳 KITCHEN
    if n.contains("microwave") || n.contains("oven") {
        return "https://images.unsplash.com/photo-1586201375761-83865001e31c"
    }

    if n.contains("chimney") {
        return "https://images.unsplash.com/photo-1600585154340-be6161a56a0c"
    }

    if n.contains("kettle") || n.contains("cook") || n.contains("pan") {
        return "https://images.unsplash.com/photo-1586201375761-83865001e31c"
    }

    // 🚿 BATHROOM
    if n.contains("toilet") {
        return "https://images.unsplash.com/photo-1584622781564-1d987f7333c1"
    }

    if n.contains("shower") || n.contains("basin") {
        return "https://images.unsplash.com/photo-1584622650111-993a426fbf0a"
    }


    // 🔒 STABLE IMAGE (NO REPEAT)
    for (key, urls) in images {
        if n.contains(key), let first = urls.first {
            let index = abs(n.hashValue) % urls.count
            return urls[index]
        }
    }

    // 🔁 Fallback
    return "https://images.unsplash.com/photo-1586023492125"
}

// --------------------------------------------------

struct ProductLinksView: View {

    @StateObject private var viewModel = ProductLinksVM()

    var body: some View {

        ZStack {
            LinearGradient(
                colors: [.red, .orange.opacity(0.85)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {

                    // HEADER
                    Text("Set Your Budget")
                        .font(.title2.bold())
                        .foregroundColor(.white)

                    Text("₹ \(Int(viewModel.budget))")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Slider(
                        value: $viewModel.budget,
                        in: 5000...100000,
                        step: 500
                    )

                    Button("Apply Budget") {
                        viewModel.fetchProducts()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black)
                    .foregroundColor(.pink)
                    .cornerRadius(22)

                    // LOADING
                    if viewModel.isLoading {
                        ProgressView("Loading...")
                            .foregroundColor(.white)
                    }

                    // ERROR
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.white)
                    }

                    // PRODUCTS
                    ForEach(viewModel.products) { product in
                        productCard(product)
                    }
                }
                .padding()
            }
        }
    }

    // --------------------------------------------------
    // PRODUCT CARD
    private func productCard(_ product: ProductLinkItem) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            AsyncImage(
                url: URL(string: imageURLForProduct(product.productName))
            ) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .clipped()
            .cornerRadius(14)

            Text(product.productName)
                .font(.headline)

            Text("₹ \(product.price)")
                .foregroundColor(.gray)

            Link(
                "Open Product",
                destination: URL(string: product.productURL)!
            )
            .foregroundColor(.blue)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(18)
        .shadow(radius: 6)
    }
}
