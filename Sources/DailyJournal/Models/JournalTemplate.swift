import Foundation
import SwiftData

@Model
final class JournalTemplate {
    var id: UUID
    var title: String
    var content: String
    
    init(title: String, content: String) {
        self.id = UUID()
        self.title = title
        self.content = content
    }
}
