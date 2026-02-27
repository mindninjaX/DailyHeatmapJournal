import Foundation
import SwiftData

@Model
final class JournalEntry {
    var id: UUID
    var date: Date
    var content: String
    
    init(date: Date = Date(), content: String = "") {
        self.id = UUID()
        // Store just the start of the day to make querying by day easier
        self.date = Calendar.current.startOfDay(for: date)
        self.content = content
    }
}
