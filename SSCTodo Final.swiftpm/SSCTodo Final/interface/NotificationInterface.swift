//
//  NotificationInterface.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

protocol NotificationUseCases {
    func scheduleNotification(for todo: TodoItem) async throws
    func cancelNotification(for todo: TodoItem) async throws
    func requestNotificationPermission() async -> Bool
    func getPendingNotifications() async -> [String]
}
