import Foundation
import SwiftData

@Model
class Note: Identifiable, Hashable {
    var id = UUID()
    var title: String
    var body: String
    var starred: Bool = false
    
    init(title: String, body: String) {
        self.title = title
        self.body = body
    }
    
    static func == (lhs: Note, rhs: Note) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}