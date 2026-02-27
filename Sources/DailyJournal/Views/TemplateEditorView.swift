import SwiftUI

struct TemplateEditorView: View {
    @Bindable var template: JournalTemplate
    
    var body: some View {
        VStack(spacing: 0) {
            TextField("Template Title", text: $template.title)
                .font(.title)
                .textFieldStyle(.plain)
                .padding()
                
            Divider()
            
            TextEditor(text: $template.content)
                .font(.system(.body, design: .monospaced))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
        }
        .navigationTitle("Edit Template")
    }
}
