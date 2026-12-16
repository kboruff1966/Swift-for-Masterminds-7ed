//
//  UI_12_12_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/14/26.
//

import SwiftUI

// Listing 12-12: Scheduling a notification
struct UI_12_12_View: View {

    @State private var appData = UserNotificationsData.shared

    @State private var inputMessage = ""
    @State private var isButtonDisabled = false

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Message:")
                TextField("Insert Message", text: $inputMessage)
                    .textFieldStyle(.roundedBorder)
            }
            HStack {
                Spacer()
                Button("Post Notification") {

                    Task {

                        let message = inputMessage.trimmingCharacters(
                            in: .whitespaces
                        )

                        if !message.isEmpty {
                            inputMessage = ""
                            await appData.postNotification(message: message)
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(isButtonDisabled)
            }

            Spacer()
        }
        .padding()
        .task {
            let authorization = await appData.askAuthorization()
            isButtonDisabled = !authorization
        }
    }

}

#Preview {
    UI_12_12_View()
}
