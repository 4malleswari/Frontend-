import SwiftUI

struct PaintDesignView: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var savedPaintStore: SavedPaintStore

    @State private var designs: [PaintDesign] = []
    @State private var isLoading = true
    @State private var errorMessage = ""

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color.purple.opacity(0.4), Color.pink.opacity(0.6)],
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
                ScrollView {
                    VStack(spacing: 22) {

                        Text("Paint Designs")
                            .font(.title.bold())
                            .foregroundColor(.white)
                            .padding(.top)

                        // ✅ FIXED: unique identity per card
                        ForEach(designs, id: \.uuid) { design in
                            paintCard(design)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
        }
        .onAppear {
            fetchPaintDesigns()
        }
    }

    func fetchPaintDesigns() {
        APIHandler.shared.getAPIValues(
            type: PaintDesignResponse.self,
            apiUrl: ServiceApi.getdesigns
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

    func paintCard(_ design: PaintDesign) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            RemoteImageView(urlString: design.image_url)
                .frame(height: 200)
                .cornerRadius(16)

            Text(design.title)
                .font(.headline)

            HStack {
                Text("Style: \(design.style)")
                Spacer()
                Text("Sunlight: \(design.sunlight_match)")
            }
            .font(.caption)
            .foregroundColor(.gray)

            Text("Best for \(design.room_type)")
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color(.systemGray6))
                .cornerRadius(10)

            // ✅ SAVE BUTTON (WORKS FOR ALL DESIGNS)
            Button {
                savedPaintStore.toggleSave(design)
            } label: {
                HStack {
                    Image(systemName: savedPaintStore.isSaved(design)
                          ? "bookmark.fill"
                          : "bookmark")
                    Text(savedPaintStore.isSaved(design) ? "Saved" : "Save")
                }
                .font(.caption)
                .foregroundColor(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    savedPaintStore.isSaved(design) ? Color.green : Color.blue
                )
                .cornerRadius(12)
            }
            .padding(.top, 4)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .padding(.horizontal)
    }
}

