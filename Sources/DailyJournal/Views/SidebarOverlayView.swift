import SwiftUI
import SwiftData

struct NativeSidebarView: View {
    @Environment(\.modelContext) private var modelContext
    var entries: [JournalEntry]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            List {
                Section(header: Text("Timeline")) {
                    let grouped = Dictionary(grouping: entries, by: { entry -> String in
                        let formatter = DateFormatter()
                        formatter.dateFormat = "MMMM yyyy"
                        return formatter.string(from: entry.date)
                    }).sorted { $0.value.first?.date ?? Date() > $1.value.first?.date ?? Date() }
                    
                    ForEach(grouped, id: \.key) { month, monthEntries in
                        DisclosureGroup(month) {
                            ForEach(monthEntries) { entry in
                                Button(action: {
                                    NotificationCenter.default.post(name: NSNotification.Name("ScrollToEntry"), object: entry.id)
                                }) {
                                    HStack {
                                        Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                                            .lineLimit(1)
                                        Spacer()
                                        if entry.content.isEmpty {
                                            Image(systemName: "circle")
                                                .foregroundStyle(.secondary)
                                        } else {
                                            Image(systemName: "circle.fill")
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .listStyle(.sidebar)
            
            Divider()
            
            // Heatmap anchored at the bottom
            VStack(alignment: .leading, spacing: 8) {
                Text("Activity")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
                
                HeatmapView(entries: entries)
                    .padding(.horizontal)
                    .padding(.bottom)
            }
            .padding(.top, 8)
            .background(Color(NSColor.windowBackgroundColor))
        }
        .toolbar {
            ToolbarItem {
                Button(action: addEntry) {
                    Label("Add Entry", systemImage: "plus")
                }
            }
        }
    }
    
    private func addEntry() {
        let newEntry = JournalEntry(date: Date(), content: "")
        modelContext.insert(newEntry)
    }
}
