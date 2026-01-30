//
//  TodoUsecases.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

protocol TodoUseCases {
    func addTodo(_ todo: TodoItem) async throws
    func updateTodo(_ todo: TodoItem) async throws
    func deleteTodo(_ todo: TodoItem) async throws
    func getTodos() async throws -> [TodoItem]
    func getTodosByCategory(_ category: String) async throws -> [TodoItem]
    func toggleCompletion(_ todo: TodoItem) async throws
}
