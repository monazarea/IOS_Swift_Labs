import UIKit
import UserNotifications

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: #selector(goToSecondScreen), name: NSNotification.Name("NavigateToSecondScreen"), object: nil)
    }

    @IBAction func tenSecondButton(_ sender: UIButton) {
        let content = UNMutableNotificationContent()
        content.title = "Time's up!"
        content.body = "10 seconds passed."
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 10, repeats: false)
        let request = UNNotificationRequest(identifier: "timeout", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }

    @IBAction func reminderButton(_ sender: UIButton) {
        let content = UNMutableNotificationContent()
        content.title = "Reminder"
        content.body = "Time to check this!"
        
        let date = Date().addingTimeInterval(5)
        let components = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: date)
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(identifier: "reminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }

    @objc func goToSecondScreen() {
        DispatchQueue.main.async {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "SecondViewController")
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}
