import SwiftUI
import PhotosUI
import UIKit

struct InteriorDetailsView: View {

    // Navigation
    @Binding var path: NavigationPath

    // MARK: - Form State
    @State private var roomLength = ""
    @State private var roomWidth  = ""

    @State private var roomType = "Select..."
    @State private var stylePreference = "Select..."
    @State private var paintColour = "Select..."
    @State private var sunlightDirection = "Select..."

    @State private var includeFurniture = false
    @State private var otherDetails = ""

    // MARK: - UI State
    @State private var showRoomType = false
    @State private var showStyle = false
    @State private var showPaint = false
    @State private var showSunlight = false
    @State private var isLoading = false
    @State private var errorMessage: String?

    // Image picker
    @State private var showGalleryPicker = false
    @State private var photoItem: PhotosPickerItem?
    @State private var selectedRoomImage: UIImage?
    @State private var selectedFurnitureImage: UIImage?

    // Allowed values
    let roomTypes = ["Bathroom", "Living Room", "Kitchen", "Bedroom"]
    let styles = ["Boho", "Industrial", "Minimalist", "Modern", "Scandinavian"]
    let paintColours = ["White", "Beige", "Light Grey", "Pastel Blue", "Mint Green"]
    let sunlightDirections = ["East", "West", "North", "South"]

    var body: some View {
        ZStack {

            LinearGradient(colors: [.cyan, .blue], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // Header
                VStack(spacing: 6) {
                    Text("Smart Room\nDesigner")
                        .font(.custom("IrishGrover-Regular", size: 30))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text("Interior Design Details")
                        .font(.custom("IrishGrover-Regular", size: 18))
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding(.top, 40)
                .padding(.bottom, 20)

                // White Card
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {

                        sectionTitle("Upload Room Image")
                        uploadBox(image: selectedRoomImage) {
                            showGalleryPicker = true
                        }

                        HStack(spacing: 14) {
                            inputBox("Length (ft)", text: $roomLength)
                            inputBox("Width (ft)", text: $roomWidth)
                        }

                        toggleBox(
                            title: "Include Existing Furniture?",
                            isOn: $includeFurniture
                        )

                        if includeFurniture {
                            sectionTitle("Upload Furniture Photos")
                            uploadBox(image: selectedFurnitureImage) {
                                showGalleryPicker = true
                            }
                        }

                        sectionTitle("Room Type")
                        dropdown(text: roomType, show: $showRoomType, options: roomTypes) {
                            roomType = $0
                        }

                        sectionTitle("Style Preference")
                        dropdown(text: stylePreference, show: $showStyle, options: styles) {
                            stylePreference = $0
                        }

                        sectionTitle("Paint Colour")
                        dropdown(text: paintColour, show: $showPaint, options: paintColours) {
                            paintColour = $0
                        }

                        sectionTitle("Sunlight Direction")
                        dropdown(text: sunlightDirection, show: $showSunlight, options: sunlightDirections) {
                            sunlightDirection = $0
                        }

                        sectionTitle("Other Details")
                        TextEditor(text: $otherDetails)
                            .frame(height: 90)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(16)

                        if let errorMessage {
                            Text(errorMessage)
                                .foregroundColor(.red)
                                .font(.caption)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(28)
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }

                // Bottom Buttons
                HStack(spacing: 14) {

                    Button("Back") {
                        path.removeLast()
                    }
                    .font(.custom("IrishGrover-Regular", size: 18))
                    .foregroundColor(.white)
                    .frame(width: 120)
                    .padding()
                    .background(Color.black)
                    .cornerRadius(30)

                    Button {
                        submitInteriorRequest()
                    } label: {
                        if isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Generate\nDesign ✨")
                        }
                    }
                    .font(.custom("IrishGrover-Regular", size: 18))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black.opacity(0.9))
                    .cornerRadius(30)
                }
                .padding()
            }
        }
        .photosPicker(
            isPresented: $showGalleryPicker,
            selection: $photoItem,
            matching: .images
        )
        .onChange(of: photoItem) { item in
            guard let item else { return }
            Task {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    if selectedRoomImage == nil {
                        selectedRoomImage = image
                    } else {
                        selectedFurnitureImage = image
                    }
                }
            }
        }
    }

    // MARK: - SUBMIT API
    func submitInteriorRequest() {

        guard
            !roomLength.isEmpty,
            !roomWidth.isEmpty,
            roomType != "Select...",
            stylePreference != "Select...",
            paintColour != "Select...",
            sunlightDirection != "Select..."
        else {
            errorMessage = "Please fill all required fields"
            return
        }

        isLoading = true
        errorMessage = nil

        let params: [String: Any] = [
            "room_length": roomLength,
            "room_width": roomWidth,
            "room_type": backendRoomType(roomType),
            "style_preference": backendStyle(stylePreference),
            "paint_colour": paintColour,
            "sunlight_direction": sunlightDirection.lowercased(),
            "match_furniture": includeFurniture ? 1 : 0,
            "other_details": otherDetails,
            "room_image": selectedRoomImage as Any
        ]

        APIHandler.shared.postImageMultipart(
            apiUrl: ServiceApi.interiorrequest,
            id: UUID().uuidString,
            parameters: params
        ) { result in
            DispatchQueue.main.async {
                isLoading = false

                switch result {
                case .success:
                    path.append(AppRoute.interiordesigns)
                case .failure(let error):
                    errorMessage = error.localizedDescription
                }
            }
        }
    }

    // MARK: - Helpers

    func backendRoomType(_ value: String) -> String {
        value.lowercased().replacingOccurrences(of: " ", with: "_")
    }

    func backendStyle(_ value: String) -> String {
        value.lowercased()
    }

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.custom("IrishGrover-Regular", size: 16))
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    func inputBox(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading) {
            sectionTitle(title)
            TextField(title, text: text)
                .keyboardType(.numberPad)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
        }
    }

    func uploadBox(image: UIImage?, onTap: @escaping () -> Void) -> some View {
        VStack(spacing: 6) {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 90)
                    .clipped()
                    .cornerRadius(16)
            } else {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 22))
                    .foregroundColor(.gray)
                Text("Click to upload")
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 90)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .onTapGesture { onTap() }
    }

    func dropdown(
        text: String,
        show: Binding<Bool>,
        options: [String],
        onSelect: @escaping (String) -> Void
    ) -> some View {

        VStack(spacing: 0) {
            Button {
                withAnimation { show.wrappedValue.toggle() }
            } label: {
                HStack {
                    Text(text)
                        .foregroundColor(text == "Select..." ? .gray : .black)
                    Spacer()
                    Image(systemName: "chevron.down")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
            }

            if show.wrappedValue {
                VStack(spacing: 0) {
                    ForEach(options, id: \.self) { item in
                        Button {
                            onSelect(item)
                            show.wrappedValue = false
                        } label: {
                            Text(item)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                        }
                        Divider()
                    }
                }
                .background(Color.white)
                .cornerRadius(16)
                .shadow(radius: 6)
            }
        }
    }

    func toggleBox(title: String, isOn: Binding<Bool>) -> some View {
        HStack {
            Text(title)
                .font(.custom("IrishGrover-Regular", size: 15))
            Spacer()
            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(.cyan)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

