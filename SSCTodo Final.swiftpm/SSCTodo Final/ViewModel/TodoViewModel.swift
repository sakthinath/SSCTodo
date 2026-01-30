//
//  TodoViewModel.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class TodoViewModel: ObservableObject {
    @Published var todos: [TodoItem] = []
    @Published var filteredTodos: [TodoItem] = []
    @Published var selectedCategory = "All"
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showAddTodo = false
    @Published var notificationPermissionGranted = false
    @Published var currentTemperature: String?
    @Published var weatherIcon: String = "cloud.sun"
    @Published var showWeather = false

    
    private let todoRepository: TodoRepository
//    private let notificationService: NotificationUseCases
    
     var categories: [String] {
        Array(Set(todos.map { $0.category })).sorted()
    }
    
    init(todoRepository: TodoRepository) {
        self.todoRepository = todoRepository
//        self.notificationService = notificationService
        Task {
//            await requestNotificationPermission()
            await loadTodos()
        }
    }
    
    func loadTodos() async {
        isLoading = true
        do {
            todos = try await todoRepository.fetchTodos()
            filterTodos()
        } catch {
            errorMessage = "Failed to load todos: \(error.localizedDescription)"
        }
        isLoading = false
    }
    
    func addTodo(_ todo: TodoItem) async {
        do {
            try await todoRepository.saveTodo(todo)
            await loadTodos()
        } catch {
            errorMessage = "Failed to add todo: \(error.localizedDescription)"
        }
    }
    
    func updateTodo(_ todo: TodoItem) async {
        do {
            try await todoRepository.updateTodo(todo)
            await loadTodos()
        } catch {
            errorMessage = "Failed to update todo: \(error.localizedDescription)"
        }
    }
    
    func deleteTodo(_ todo: TodoItem) async {
        do {
            try await todoRepository.deleteTodo(todo)
            await loadTodos()
        } catch {
            errorMessage = "Failed to delete todo: \(error.localizedDescription)"
        }
    }
    
    func toggleCompletion(_ todo: TodoItem) async {
        var updatedTodo = todo
        updatedTodo.isCompleted.toggle()
        await updateTodo(updatedTodo)
    }
    
    func filterTodos() {
        if selectedCategory == "All" {
            filteredTodos = todos.sorted { $0.dueDate < $1.dueDate }
        } else {
            filteredTodos = todos
                .filter { $0.category == selectedCategory }
                .sorted { $0.dueDate < $1.dueDate }
        }
    }
    
    func requestNotificationPermission() async {
//        notificationPermissionGranted = await notificationService.requestNotificationPermission()
    }
    
    func updateSelectedCategory(_ category: String) {
        selectedCategory = category
        filterTodos()
    }
    
    // Statistics
    var completedCount: Int {
        todos.filter { $0.isCompleted }.count
    }
    
    var pendingCount: Int {
        todos.filter { !$0.isCompleted }.count
    }
    
    var highPriorityCount: Int {
        todos.filter { $0.priority == .high && !$0.isCompleted }.count
    }
}
