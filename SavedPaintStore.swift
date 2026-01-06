import SwiftUI
import Combine

class SavedPaintStore: ObservableObject {

    // Keyed by backend id
    @Published private(set) var savedDesigns: [Int: PaintDesign] = [:]

    func toggleSave(_ design: PaintDesign) {
        if savedDesigns[design.id] != nil {
            savedDesigns.removeValue(forKey: design.id)
        } else {
            savedDesigns[design.id] = design
        }
    }

    func isSaved(_ design: PaintDesign) -> Bool {
        savedDesigns[design.id] != nil
    }

    // For saved preview screens
    var savedList: [PaintDesign] {
        Array(savedDesigns.values)
    }
}

