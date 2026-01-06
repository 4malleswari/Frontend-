import SwiftUI

struct RemoteImageView: View {

    let urlString: String
    @State private var image: UIImage?
    @State private var isLoading = true

    var body: some View {
        ZStack {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()

            } else if isLoading {
                ProgressView()

            } else {
                Image(systemName: "photo")
                    .font(.largeTitle)
                    .foregroundColor(.gray)
            }
        }
        .background(Color.gray.opacity(0.15))
        .onAppear {
            loadImage()
        }
    }

    private func loadImage() {

        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }

        // 🔍 DEBUG (YOU WILL SEE THIS IN CONSOLE)
        print("🔵 Loading image:", url.absoluteString)

        var request = URLRequest(
            url: url,
            cachePolicy: .reloadIgnoringLocalAndRemoteCacheData,
            timeoutInterval: 30
        )

        request.setValue(
            "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)",
            forHTTPHeaderField: "User-Agent"
        )

        URLSession.shared.dataTask(with: request) { data, response, error in

            DispatchQueue.main.async {

                if let data,
                   let img = UIImage(data: data) {
                    self.image = img
                } else {
                    print("🔴 Image failed:", error?.localizedDescription ?? "Unknown error")
                }

                self.isLoading = false
            }
        }.resume()
    }
}

