//
//  UserNotificationsData.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/14/26.
//

import SwiftUI
import UserNotifications

@Observable
class UserNotificationsData {

    @ObservationIgnored
    let center = UNUserNotificationCenter.current()

    static let shared = UserNotificationsData()
    private init() {}

    func askAuthorization() async -> Bool {

        do {

            let authorized = try await center.requestAuthorization(options: [
                .alert, .sound,
            ])

            return authorized

        } catch {
            print("Error: \(error)")
            return false
        }
    }

    func postNotification(message: String) async {

        guard
            await center.notificationSettings().authorizationStatus
                == .authorized
        else {
            return
        }

        let content = UNMutableNotificationContent()
        content.title = "Reminder"
        content.body = message
        content.sound = UNNotificationSound(
            named: UNNotificationSoundName(rawValue: "alarm.mp3")
        )

        let idImage = "attach-\(UUID())"
        if let urlImage = await getThumbnail(id: idImage) {
            if let attachment = try? UNNotificationAttachment(
                identifier: idImage,
                url: urlImage,
                options: nil
            ) {
                content.attachments = [attachment]
            }
        }

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: 10,
            repeats: false
        )

        let id = "reminder-\(UUID())"

        let request = UNNotificationRequest(
            identifier: id,
            content: content,
            trigger: trigger
        )

        do {
            try await center.add(request)
        } catch {
            print("Error: \(error)")
        }
    }

    func getThumbnail(id: String) async -> URL? {

        let manager = FileManager.default

        guard
            let docURL = manager.urls(
                for: .documentDirectory,
                in: .userDomainMask
            ).first,
            let image = UIImage(named: "husky"),
            let thumbnail = await image.byPreparingThumbnail(
                ofSize: CGSize(width: 100, height: 100)
            ),
            let imageData = thumbnail.pngData()
        else {
            return nil
        }

        let fileURL = docURL.appendingPathComponent("\(id).png")
        guard (try? imageData.write(to: fileURL)) != nil else {
            return nil
        }
        return fileURL
    }

}
