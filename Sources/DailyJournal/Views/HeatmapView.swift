import SwiftUI

struct HeatmapView: View {
    var entries: [JournalEntry]
    
    let columns = 16
    let rows = 7
    
    var body: some View {
        let entryCounts = Dictionary(grouping: entries, by: { Calendar.current.startOfDay(for: $0.date) })
            .mapValues { $0.count }
        
        let today = Calendar.current.startOfDay(for: Date())
        let weekday = Calendar.current.component(.weekday, from: today) // 1 = Sun, 7 = Sat
        let daysToSaturday = 7 - weekday
        
        let gridEndDate = Calendar.current.date(byAdding: .day, value: daysToSaturday, to: today)!
        let totalDays = columns * rows
        let gridStartDate = Calendar.current.date(byAdding: .day, value: -(totalDays - 1), to: gridEndDate)!
        
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                ForEach(0..<columns, id: \.self) { week in
                    VStack(spacing: 4) {
                        ForEach(0..<rows, id: \.self) { day in
                            let offset = week * rows + day
                            let date = Calendar.current.date(byAdding: .day, value: offset, to: gridStartDate)!
                            
                            let isFuture = date > today
                            let count = entryCounts[date] ?? 0
                            
                            RoundedRectangle(cornerRadius: 2)
                                .fill(color(for: count, isFuture: isFuture))
                                .frame(width: 10, height: 10)
                                .help(isFuture ? "" : "\(date.formatted(date: .abbreviated, time: .omitted)): \(count) entries")
                                .opacity(isFuture ? 0.0 : 1.0)
                        }
                    }
                }
            }
        }
    }
    
    private func color(for count: Int, isFuture: Bool) -> Color {
        if isFuture {
            return Color.clear
        }
        
        if count == 0 {
            return Color(NSColor.separatorColor).opacity(0.3)
        } else if count == 1 {
            return Color.green.opacity(0.4)
        } else if count == 2 {
            return Color.green.opacity(0.6)
        } else if count == 3 {
            return Color.green.opacity(0.8)
        } else {
            return Color.green
        }
    }
}
