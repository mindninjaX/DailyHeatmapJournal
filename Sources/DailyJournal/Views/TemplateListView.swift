import SwiftUI
import SwiftData

struct TemplateListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalTemplate.title) private var templates: [JournalTemplate]
    @Binding var selectedTemplate: JournalTemplate?
    
    var body: some View {
        List(selection: $selectedTemplate) {
            ForEach(templates) { template in
                NavigationLink(value: template) {
                    Text(template.title.isEmpty ? "Untitled" : template.title)
                        .font(.headline)
                }
            }
            .onDelete(perform: deleteTemplates)
        }
        .navigationTitle("Templates")
        .toolbar {
            ToolbarItem {
                Button(action: addTemplate) {
                    Label("Add Template", systemImage: "plus")
                }
            }
        }
    }
    
    private func addTemplate() {
        let newTemplate = JournalTemplate(title: "New Template", content: "")
        modelContext.insert(newTemplate)
        selectedTemplate = newTemplate
    }
    
    private func deleteTemplates(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                if selectedTemplate == templates[index] {
                    selectedTemplate = nil
                }
                modelContext.delete(templates[index])
            }
        }
    }
}
