//
//  AddTodoCardView.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import SwiftUI

struct AddTodoForm: View {
    @Binding var isPresented: Bool
    let onSave: (TodoItem) -> Void
    
    @State private var title = ""
    @State private var description = ""
    @State private var dueDate = Date().addingTimeInterval(3600) // 1 hour from now
    @State private var priority: TodoItem.Priority = .medium
    @State private var category = "General"
    @State private var categories = ["General", "Study", "Assignment", "Project", "Personal"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Task Details")) {
                    TextField("Title", text: $title)
                    TextField("Description", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section(header: Text("Category")) {
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section(header: Text("Priority")) {
                    Picker("Priority", selection: $priority) {
                        ForEach(TodoItem.Priority.allCases, id: \.self) { priority in
                            Label(priority.rawValue, systemImage: priorityIcon(priority))
                                .tag(priority)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section(header: Text("Due Date")) {
                    DatePicker("Due Date", selection: $dueDate, in: Date()...)
                        .datePickerStyle(.graphical)
                }
            }
            .navigationTitle("Add New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTodo()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func priorityIcon(_ priority: TodoItem.Priority) -> String {
        switch priority {
        case .low: return "arrow.down"
        case .medium: return "minus"
        case .high: return "exclamationmark.triangle"
        }
    }
    
    private func saveTodo() {
        let todo = TodoItem(
            title: title,
            description: description,
            dueDate: dueDate,
            priority: priority,
            category: category
        )
        onSave(todo)
        isPresented = false
    }
}
