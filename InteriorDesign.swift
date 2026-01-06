import SwiftUI

struct InteriorDesignView: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var savedInteriorStore: SavedInteriorStore

    @State private var designs: [InteriorDesignItem] = []
    @State private var isLoading = true
    @State private var errorMessage = ""

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [Color.pink.opacity(0.5), Color.purple.opacity(0.7)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            if isLoading {
                ProgressView("Loading Designs...")
                    .foregroundColor(.white)

            } else if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)

            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 26) {

                        Text("Interior Designs")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.top, 20)

                        // ✅ NO indices
                        ForEach(designs, id: \.uuid) { design in
                            designCard(design)
                        }

                        Button {
                            path.append(AppRoute.productlinks)
                        } label: {
                            Text("Set Budget")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.black)
                                .cornerRadius(30)
                                .padding(.horizontal)
                        }
                    }
                }
            }
        }
        .onAppear {
            fetchInteriorDesigns()
        }
    }

    // MARK: - Fetch Interior Designs
    func fetchInteriorDesigns() {
        APIHandler.shared.getAPIValues(
            type: InteriorDesignResponse.self,
            apiUrl: ServiceApi.interiordesigns
        ) { result in

            DispatchQueue.main.async {
                isLoading = false
            }

            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    designs = response.designs
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    errorMessage = error.localizedDescription
                }
            }
        }
    }

    func designCard(_ design: InteriorDesignItem) -> some View {

        VStack(alignment: .leading, spacing: 14) {

            RemoteImageView(urlString: design.image_url)
                .frame(height: 220)
                .cornerRadius(18)

            Text(design.title)
                .font(.headline)

            HStack {
                Text("Style: \(design.style)")
                Spacer()
                Text(design.room_type)
            }
            .font(.caption)
            .foregroundColor(.gray)

            // ✅ SHARED SAVE
            Button {
                savedInteriorStore.toggleSave(design)
            } label: {
                HStack {
                    Image(systemName:
                        savedInteriorStore.isSaved(design)
                        ? "bookmark.fill"
                        : "bookmark"
                    )
                    Text(savedInteriorStore.isSaved(design) ? "Saved" : "Save")
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    savedInteriorStore.isSaved(design)
                    ? Color.gray
                    : Color.green
                )
                .cornerRadius(14)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(24)
        .padding(.horizontal)
    }
}
