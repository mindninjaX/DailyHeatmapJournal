import SwiftUI
import SwiftData

struct InfiniteScrollFeed: View {
    @Environment(\.modelContext) private var modelContext
    var entries: [JournalEntry]
    
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 24) {
                    ForEach(entries) { entry in
                        JournalEntryCard(entry: entry)
                            .id(entry.id)
                            .padding(.horizontal)
                    }
                }
                .padding(.vertical, 24)
            }
            .background(Color(NSColor.textBackgroundColor))
            .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("ScrollToEntry"))) { notification in
                if let entryId = notification.object as? UUID {
                    withAnimation {
                        proxy.scrollTo(entryId, anchor: .top)
                    }
                }
            }
        }
    }
}

struct JournalEntryCard: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var entry: JournalEntry
    @State private var isEditing = false
    
    var body: some View {
        GroupBox {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.headline)
                        .foregroundStyle(.secondary)
                        
                    Spacer()
                    
                    Button(action: {
                        withAnimation {
                            modelContext.delete(entry)
                        }
                    }) {
                        Image(systemName: "trash")
                            .foregroundStyle(.red)
                    }
                    .buttonStyle(.borderless)
                }
                
                Divider()
                
                ZStack(alignment: .topLeading) {
                    if entry.content.isEmpty && !isEditing {
                        Text("What's on your mind today?")
                            .foregroundStyle(.tertiary)
                            .padding(.top, 8)
                            .padding(.leading, 5)
                            .allowsHitTesting(false)
                    }
                    
                    TextEditor(text: $entry.content)
                        .font(.system(.body, design: .monospaced))
                        .frame(minHeight: 100)
                        .onTapGesture {
                            isEditing = true
                        }
                }
            }
            .padding(8)
        }
    }
}
