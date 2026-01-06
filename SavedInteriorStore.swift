import SwiftUI
import Combine

class SavedInteriorStore: ObservableObject {

    @Published private(set) var savedDesigns: [Int: InteriorDesignItem] = [:]

    func toggleSave(_ design: InteriorDesignItem) {
        if savedDesigns[design.id] != nil {
            savedDesigns.removeValue(forKey: design.id)
        } else {
            savedDesigns[design.id] = design
        }
    }

    func isSaved(_ design: InteriorDesignItem) -> Bool {
        savedDesigns[design.id] != nil
    }

    var savedList: [InteriorDesignItem] {
        Array(savedDesigns.values)
    }
}
