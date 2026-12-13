//
//  File.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/13/26.
//

// Listing 12-9: Listening to keyboard notifications
import SwiftUI

@MainActor
@Observable
public class KeyboardNotificationData {

    @ObservationIgnored let center = NotificationCenter.default
    public var scrollOffset: CGFloat = 0

    public static let shared: KeyboardNotificationData =
        KeyboardNotificationData()

    private init() {
        Task {
            await receiveNotificationOpen()
        }

        Task {
            await receiveNotificationClose()
        }
    }

    public func receiveNotificationOpen() async {
        let name = UIWindow.keyboardDidShowNotification
        for await _ in center.notifications(named: name, object: nil) {
            scrollOffset = -20
        }
    }

    public func receiveNotificationClose() async {
        let name = UIWindow.keyboardDidHideNotification
        for await _ in center.notifications(named: name, object: nil) {
            scrollOffset = 0
        }
    }
}
