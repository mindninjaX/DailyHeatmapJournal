import SwiftUI

struct EditorView: View {
    @Bindable var entry: JournalEntry
    @State private var isPreviewMode: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                DatePicker("Date", selection: $entry.date, displayedComponents: .date)
                    .datePickerStyle(.field)
                    .labelsHidden()
                Spacer()
                Button(action: {
                    isPreviewMode.toggle()
                }) {
                    Label(isPreviewMode ? "Edit Markdown" : "Preview Markdown", systemImage: isPreviewMode ? "pencil" : "eye")
                }
                .buttonStyle(.bordered)
            }
            .padding()
            
            Divider()
            
            if isPreviewMode {
                ScrollView {
                    Text(LocalizedStringKey(entry.content.isEmpty ? "No content yet" : entry.content))
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(Color(nsColor: .textBackgroundColor))
            } else {
                TextEditor(text: $entry.content)
                    .font(.system(.body, design: .monospaced))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
            }
        }
        .navigationTitle("Edit Entry")
    }
}
