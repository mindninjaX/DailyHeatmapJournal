import SwiftUI
import SwiftData

struct HeatmapContainerView: View {
    @Query private var entries: [JournalEntry]
    
    var body: some View {
        VStack {
            Text("Activity Heatmap")
                .font(.largeTitle)
                .padding(.top, 40)
            
            HeatmapView(entries: entries)
                .padding()
            
            Spacer()
        }
        .navigationTitle("Activity Heatmap")
    }
}
