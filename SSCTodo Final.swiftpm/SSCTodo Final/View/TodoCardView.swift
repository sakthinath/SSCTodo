//
//  TodoCardView.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import SwiftUI

struct TodoCardView: View {
    let todo: TodoItem
    let onToggle: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Checkbox
            Button(action: onToggle) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(todo.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                // Title
                Text(todo.title)
                    .font(.headline)
                    .strikethrough(todo.isCompleted, color: .gray)
                    .foregroundColor(todo.isCompleted ? .gray : .primary)
                
                // Description
                if !todo.description.isEmpty {
                    Text(todo.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
                
                // Info Row
                HStack {
                    // Priority
                    Label(todo.priority.rawValue, systemImage: priorityIcon)
                        .font(.caption2)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(priorityColor.opacity(0.2))
                        .foregroundColor(priorityColor)
                        .cornerRadius(4)
                    
                    // Category
                    if !todo.category.isEmpty {
                        Text(todo.category)
                            .font(.caption2)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.2))
                            .foregroundColor(.blue)
                            .cornerRadius(4)
                    }
                    
                    Spacer()
                    
                    // Due Date
                    Text(formattedDate)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // Delete Button
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
    
    private var priorityIcon: String {
        switch todo.priority {
        case .low: return "arrow.down"
        case .medium: return "minus"
        case .high: return "exclamationmark.triangle"
        }
    }
    
    private var priorityColor: Color {
        switch todo.priority {
        case .low: return .green
        case .medium: return .orange
        case .high: return .red
        }
    }
    
    private var formattedDate: String {
        if Calendar.current.isDateInToday(todo.dueDate) {
            return "Today, \(todo.dueDate.formatted(date: .omitted, time: .shortened))"
        } else if Calendar.current.isDateInTomorrow(todo.dueDate) {
            return "Tomorrow, \(todo.dueDate.formatted(date: .omitted, time: .shortened))"
        } else {
            return todo.dueDate.formatted(date: .abbreviated, time: .shortened)
        }
    }
}





