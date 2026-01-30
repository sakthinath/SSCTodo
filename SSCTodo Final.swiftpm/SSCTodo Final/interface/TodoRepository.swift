//
//  TodoRepository.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import Foundation

protocol TodoRepository {
    func saveTodo(_ todo: TodoItem) async throws
    func updateTodo(_ todo: TodoItem) async throws
    func deleteTodo(_ todo: TodoItem) async throws
    func fetchTodos() async throws -> [TodoItem]
    func fetchTodos(by category: String) async throws -> [TodoItem]
}
