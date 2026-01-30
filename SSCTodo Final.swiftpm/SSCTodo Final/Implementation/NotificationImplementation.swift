//
//  NotificationImplementation.swift
//  SSCTodo
//
//  Created by Sathyanath Banka on 19/01/26.
//

import UserNotifications
import Foundation

class NotificationService: NotificationUseCases {
    private let center = UNUserNotificationCenter.current()
    
    func requestNotificationPermission() async -> Bool {
        do {
            let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
            return granted
        } catch {
            print("Error requesting notification permission: \(error)")
            return false
        }
    }
    
    func scheduleNotification(for todo: TodoItem) async throws {
        // Don't schedule notifications for completed todos
        guard !todo.isCompleted else {
            return
        }
        
        // Only schedule if due date is in the future
        guard todo.dueDate > Date() else {
            print("Cannot schedule notification for past due date")
            return
        }
        
        let content = UNMutableNotificationContent()
        content.title = "⏰ Todo Reminder: \(todo.title)"
        content.body = todo.description.isEmpty ? "Task is due soon!" : todo.description
        content.sound = .default
        content.categoryIdentifier = "TODO_REMINDER"
        
        // Schedule notification 15 minutes before due date
        let reminderDate = todo.dueDate.addingTimeInterval(-15 * 60)
        
        // Only schedule if reminder date is in the future
        guard reminderDate > Date() else {
            // If reminder date is in the past, schedule for the due date itself
            let triggerDate = Calendar.current.dateComponents(
                [.year, .month, .day, .hour, .minute],
                from: todo.dueDate
            )
            let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
            
            let request = UNNotificationRequest(
                identifier: todo.id.uuidString,
                content: content,
                trigger: trigger
            )
            
            try await center.add(request)
            return
        }
        
        let triggerDate = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: reminderDate
        )
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
        
        let request = UNNotificationRequest(
            identifier: todo.id.uuidString,
            content: content,
            trigger: trigger
        )
        
        try await center.add(request)
    }
    
    func cancelNotification(for todo: TodoItem) async throws {
        center.removePendingNotificationRequests(withIdentifiers: [todo.id.uuidString])
    }
    
    func getPendingNotifications() async -> [String] {
        let requests = await center.pendingNotificationRequests()
        return requests.map { $0.identifier }
    }
}
