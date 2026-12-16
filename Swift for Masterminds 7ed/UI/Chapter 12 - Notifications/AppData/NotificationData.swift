//
//  NotificationData.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/12/26.
//

import SwiftUI

@Observable
class NotificationData {

    var total: Int = 0
    @ObservationIgnored var titles: [String] = []

    static let shared = NotificationData()

    private init() {
        //        Task {
        //            await readNotifications()
        //        }

        // Listing 12-6: Cancelling the task
        let myTask = Task {
            await readNotifications()
        }

        Timer.scheduledTimer(withTimeInterval: 20, repeats: false) { timer in
            myTask.cancel()
            print("task canceled")
        }
    }

    func readNotifications() async {

        let center = NotificationCenter.default
        let name = Notification.Name("Update Data")

        for await notification in center.notifications(named: name, object: nil)
        {
            // Listing 12-5: Reading the value in the notification
            if notification.userInfo?["type"] as? String == "Miracle" {
                print("Miracle was inserted")
            }

            total = titles.count
        }
        
        print("break for loop")
    }
}
