import SwiftUI
import PhotosUI

struct PaintDetailsView: View {

    @Binding var path: NavigationPath

    // MARK: - Room Image
    @State private var roomImageItem: PhotosPickerItem?
    @State private var roomImage: UIImage?

    // MARK: - Inputs
    @State private var sunlight = ""
    @State private var roomType = ""
    @State private var style = ""
    @State private var otherDetails = ""

    // MARK: - Furniture
    @State private var matchFurniture = false
    @State private var furnitureItems: [PhotosPickerItem] = []
    @State private var furnitureImages: [UIImage] = []

    // MARK: - UI State
    @State private var isLoading = false
    @State private var alertMessage = ""
    @State private var showAlert = false

    // MARK: - OPTIONS
    let sunlightOptions = ["East", "West", "North", "South"]

    let roomTypes = [
        "Living Room",
        "Bedroom",
        "Kitchen",
        "Bathroom"
    ]

    // MARK: - DYNAMIC STYLE OPTIONS
    var styleOptions: [String] {
        switch roomType {
        case "Living Room", "Kitchen":
            return [
                "Calm & Fresh",
                "Designer",
                "Formal",
                "Patterns",
                "Traditional"
            ]

        case "Bedroom":
            return [
                "Calm & Fresh",
                "Designer",
                "Formal",
                "Patterns"
            ]

        case "Bathroom":
            return [
                "Calm & Fresh",
                "Formal",
                "Traditional"
            ]

        default:
            return []
        }
    }

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color.orange.opacity(0.6), Color.pink.opacity(0.6)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {

                ScrollView(showsIndicators: false) {

                    VStack(spacing: 18) {

                        Text("Smart Room\nDesigner")
                            .font(.custom("IrishGrover-Regular", size: 28))
                            .multilineTextAlignment(.center)

                        VStack(spacing: 16) {

                            // ROOM IMAGE
                            PhotosPicker(selection: $roomImageItem, matching: .images) {
                                uploadBox(image: roomImage)
                            }
                            .onChange(of: roomImageItem) { item in
                                loadImage(item: item) { roomImage = $0 }
                            }

                            dropdown("Sunlight Direction", sunlightOptions, $sunlight)

                            // ROOM TYPE
                            dropdown("Room Type *", roomTypes, $roomType)
                                .onChange(of: roomType) { _ in
                                    style = "" // reset style when room changes
                                }

                            // STYLE (DISABLED UNTIL ROOM TYPE SELECTED)
                            dropdown(
                                roomType.isEmpty ? "Select Room Type First" : "Style Pattern *",
                                styleOptions,
                                $style
                            )
                            .disabled(roomType.isEmpty)
                            .opacity(roomType.isEmpty ? 0.5 : 1)

                            Toggle("Match Furniture", isOn: $matchFurniture)
                                .toggleStyle(SwitchToggleStyle(tint: .pink))

                            if matchFurniture {
                                furnitureUploadSection
                            }

                            TextEditor(text: $otherDetails)
                                .frame(height: 90)
                                .padding(8)
                                .background(Color.gray.opacity(0.12))
                                .cornerRadius(12)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(22)
                        .padding(.horizontal)
                    }
                }

                // SUBMIT BUTTON
                Button {
                    submitForm()
                } label: {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("Generate Design ✨")
                            .font(.custom("IrishGrover-Regular", size: 18))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .buttonStyle(PrimaryButtonStyle(color: .black))
                .padding()
            }
        }
        .alert("Message", isPresented: $showAlert) {
            Button("OK") {}
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - SUBMIT FORM
    func submitForm() {

        guard let roomImage else {
            alertMessage = "Please upload room image"
            showAlert = true
            return
        }

        guard !roomType.isEmpty else {
            alertMessage = "Please select room type"
            showAlert = true
            return
        }

        guard !style.isEmpty else {
            alertMessage = "Please select style pattern"
            showAlert = true
            return
        }

        var params: [String: Any] = [
            "room_image": roomImage,
            "sunlight_direction": sunlight,
            "room_type": roomType,
            "style_pattern": style,
            "match_furniture": matchFurniture ? 1 : 0,
            "other_details": otherDetails
        ]

        if matchFurniture {
            for (index, img) in furnitureImages.enumerated() {
                params["furniture_images[\(index)]"] = img
            }
        }

        isLoading = true

        APIHandler.shared.postImageMultipart(
            apiUrl: ServiceApi.paintrequest,
            id: UUID().uuidString,
            parameters: params
        ) { result in
            DispatchQueue.main.async {
                isLoading = false

                switch result {
                case .success(let json):
                    alertMessage = (json as? [String: Any])?["message"] as? String ?? "Success"
                    showAlert = true
                    path.append(AppRoute.paintdesigns(requestId: 0))

                case .failure(let error):
                    alertMessage = error.localizedDescription
                    showAlert = true
                }
            }
        }
    }

    // MARK: - FURNITURE UPLOAD
    var furnitureUploadSection: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text("Upload Furniture Images")
                .font(.subheadline)

            PhotosPicker(selection: $furnitureItems, matching: .images) {
                uploadBox(image: nil)
            }
            .onChange(of: furnitureItems) { items in
                furnitureImages.removeAll()
                for item in items {
                    loadImage(item: item) { img in
                        if let img {
                            furnitureImages.append(img)
                        }
                    }
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(furnitureImages, id: \.self) { img in
                        Image(uiImage: img)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
    }

    // MARK: - HELPERS
    func loadImage(item: PhotosPickerItem?, completion: @escaping (UIImage?) -> Void) {
        item?.loadTransferable(type: Data.self) { result in
            DispatchQueue.main.async {
                if let data = try? result.get() {
                    completion(UIImage(data: data))
                } else {
                    completion(nil)
                }
            }
        }
    }

    func dropdown(_ title: String, _ options: [String], _ selection: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.subheadline)

            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection.wrappedValue = option
                    }
                }
            } label: {
                HStack {
                    Text(selection.wrappedValue.isEmpty ? "Select" : selection.wrappedValue)
                        .foregroundColor(selection.wrappedValue.isEmpty ? .gray : .black)
                    Spacer()
                    Image(systemName: "chevron.down")
                }
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(12)
            }
        }
    }

    func uploadBox(image: UIImage?) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.15))
                .frame(height: 150)

            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .clipped()
                    .cornerRadius(16)
            } else {
                VStack(spacing: 8) {
                    Image(systemName: "photo.on.rectangle")
                        .font(.system(size: 28))
                        .foregroundColor(.gray)
                    Text("Tap to upload")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
    }
}

