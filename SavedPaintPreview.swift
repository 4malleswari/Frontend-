import SwiftUI

struct SavedPaintPreviewView: View {

    @Binding var path: NavigationPath
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var savedPaintStore: SavedPaintStore

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.35, blue: 0.35),
                    Color.red
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 26) {

                    Text("Saved Paint Designs")
                        .font(.custom("TimesNewRomanPS-BoldMT", size: 30))
                        .foregroundColor(.white)
                        .padding(.top, 20)

                    // ✅ FIX: Convert Dictionary → Array
                    ForEach(savedPaintStore.savedList, id: \.uuid) { design in
                        VStack(alignment: .leading, spacing: 14) {

                            Text(design.title)
                                .font(.headline)
                                .foregroundColor(.white)

                            RemoteImageView(urlString: design.image_url)
                                .frame(height: 210)
                                .cornerRadius(18)
                        }
                        .padding(.horizontal)
                    }

                    Button {
                        dismiss()
                    } label: {
                        Text("Back")
                            .font(.headline)
                            .foregroundColor(.red)
                            .padding(.horizontal, 50)
                            .padding(.vertical, 14)
                            .background(Color.black)
                            .cornerRadius(30)
                    }
                    .padding(.bottom, 30)
                }
            }
        }
    }
}

