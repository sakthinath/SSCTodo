//
//  TODOItem.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import Foundation

struct TodoItem: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var description: String
    var isCompleted: Bool
    var dueDate: Date
    var priority: Priority
    var category: String
    
    enum Priority: String, CaseIterable, Codable {
        case low = "Low"
        case medium = "Medium"
        case high = "High"
    }
    
    init(id: UUID = UUID(),
         title: String,
         description: String = "",
         isCompleted: Bool = false,
         dueDate: Date = Date(),
         priority: Priority = .medium,
         category: String = "General") {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.dueDate = dueDate
        self.priority = priority
        self.category = category
    }
}

// Domain/Entities/NotificationSettings.swift
struct NotificationSettings: Codable {
    var isEnabled: Bool
    var reminderTime: TimeInterval // minutes before
}
