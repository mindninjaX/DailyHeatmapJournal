import SwiftUI
import SwiftData

struct JournalsListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    @Binding var selectedEntry: JournalEntry?
    
    @State private var showingTemplateSheet = false
    @Query(sort: \JournalTemplate.title) private var templates: [JournalTemplate]
    
    var body: some View {
        List(selection: $selectedEntry) {
            ForEach(entries) { entry in
                NavigationLink(value: entry) {
                    VStack(alignment: .leading) {
                        Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                            .font(.headline)
                        Text(entry.content.isEmpty ? "No content" : entry.content.prefix(50).trimmingCharacters(in: .whitespacesAndNewlines))
                            .lineLimit(1)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .onDelete(perform: deleteEntries)
        }
        .navigationTitle("Journals")
        .toolbar {
            ToolbarItem {
                Menu {
                    Button("Empty Entry") {
                        addEntry(fetchTemplate: nil)
                    }
                    Divider()
                    ForEach(templates) { template in
                        Button("From: \(template.title)") {
                            addEntry(fetchTemplate: template)
                        }
                    }
                } label: {
                    Label("Add Entry", systemImage: "plus")
                }
            }
        }
    }
    
    private func addEntry(fetchTemplate template: JournalTemplate?) {
        let newEntry = JournalEntry(date: Date(), content: template?.content ?? "")
        modelContext.insert(newEntry)
        selectedEntry = newEntry
    }
    
    private func deleteEntries(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                if selectedEntry == entries[index] {
                    selectedEntry = nil
                }
                modelContext.delete(entries[index])
            }
        }
    }
}
