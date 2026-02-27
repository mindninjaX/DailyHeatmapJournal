import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    
    var body: some View {
        NavigationSplitView {
            NativeSidebarView(entries: entries)
                .navigationSplitViewColumnWidth(min: 250, ideal: 250, max: 300)
        } detail: {
            InfiniteScrollFeed(entries: entries)
        }
        .frame(minWidth: 800, minHeight: 600)
    }
}
