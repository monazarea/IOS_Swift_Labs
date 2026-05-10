import UserNotifications
import SwiftUI

class NotificationManager: NSObject, ObservableObject, UNUserNotificationCenterDelegate {
    
    // Published variable to trigger navigation in SwiftUI
    @Published var navigateToSecondScreen = false
    
    override init() {
        super.init()
        UNUserNotificationCenter.current().delegate = self
    }
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted { print("Permission granted") }
        }
    }
    
    // 1. Time Interval Trigger (10 seconds)
    func scheduleIntervalNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Timer Up!"
        content.body = "10 seconds have passed."
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 10, repeats: false)
        let request = UNNotificationRequest(identifier: "intervalID", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    // 2. Date Component Trigger (e.g., 5 seconds from now for testing)
    func scheduleDateNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Reminder"
        content.body = "This is your scheduled reminder."
        content.sound = .default
        
        // Setting up components for "now + 5 seconds"
        var dateComponents = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: Date().addingTimeInterval(5))
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
        let request = UNNotificationRequest(identifier: "dateID", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    // REQUIREMENT: Foreground handling
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        // This makes the notification appear even if the app is open
        completionHandler([.banner, .sound, .badge])
    }
    
    // REQUIREMENT: Navigation on click
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        // Trigger navigation
        DispatchQueue.main.async {
            self.navigateToSecondScreen = true
        }
        completionHandler()
    }
}
