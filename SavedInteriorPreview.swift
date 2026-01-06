import SwiftUI

struct SavedInteriorPreviewView: View {

    @Environment(\.dismiss) private var dismiss
    @Binding var path: NavigationPath
    @EnvironmentObject var savedInteriorStore: SavedInteriorStore

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color.pink, Color.purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 26) {

                    Text("Saved Interior Designs")
                        .font(.custom("TimesNewRomanPS-BoldMT", size: 30))
                        .foregroundColor(.white)
                        .padding(.top, 20)

                    // ✅ FIX: ARRAY, NOT DICTIONARY
                    ForEach(savedInteriorStore.savedList, id: \.uuid) { design in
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

