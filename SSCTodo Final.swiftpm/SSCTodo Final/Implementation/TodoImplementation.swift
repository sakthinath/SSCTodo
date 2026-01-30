//
//  TodoImplementation.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import Foundation

class LocalTodoRepository: TodoRepository {
    private let userDefaultsKey = "todos"
    
    init() {
        
    }
    
    func saveTodo(_ todo: TodoItem) async throws {
        var todos = try await fetchTodos()
        todos.append(todo)
        try saveTodos(todos)
        
        // Schedule notification
//        do {
//            try await notificationService.scheduleNotification(for: todo)
//        } catch {
//            print("Failed to schedule notification: \(error)")
//            // Don't fail the save if notification fails
//        }
    }
    
    func updateTodo(_ todo: TodoItem) async throws {
        var todos = try await fetchTodos()
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            let oldTodo = todos[index]
            todos[index] = todo
            try saveTodos(todos)
            
            // Update notification
            do {
                // Cancel old notification
//                try await notificationService.cancelNotification(for: oldTodo)
                
                // If todo is not completed, schedule new notification
                if !todo.isCompleted {
//                    try await notificationService.scheduleNotification(for: todo)
                }
            } catch {
                print("Failed to update notification: \(error)")
                // Don't fail the update if notification fails
            }
        }
    }
    
    func deleteTodo(_ todo: TodoItem) async throws {
        var todos = try await fetchTodos()
        todos.removeAll { $0.id == todo.id }
        try saveTodos(todos)
        
        // Cancel notification
//        do {
//            try await notificationService.cancelNotification(for: todo)
//        } catch {
//            print("Failed to cancel notification: \(error)")
//            // Don't fail the delete if notification fails
//        }
    }
    
    func fetchTodos() async throws -> [TodoItem] {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey) else {
            return []
        }
        return try JSONDecoder().decode([TodoItem].self, from: data)
    }
    
    func fetchTodos(by category: String) async throws -> [TodoItem] {
        let todos = try await fetchTodos()
        return todos.filter { $0.category == category }
    }
    
    private func saveTodos(_ todos: [TodoItem]) throws {
        let data = try JSONEncoder().encode(todos)
        UserDefaults.standard.set(data, forKey: userDefaultsKey)
    }
}
