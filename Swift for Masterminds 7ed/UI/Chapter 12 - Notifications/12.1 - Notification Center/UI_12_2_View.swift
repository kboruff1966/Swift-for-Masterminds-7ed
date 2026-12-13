//
//  UI_12_2_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/12/26.
//

import MyLibrary
import SwiftUI

// Listing 12-2: Listening to notifications
struct UI_12_2_View: View {

    @State private var appData = NotificationData.shared

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("Total Books:")
                    Text("\(appData.total)")
                        .font(.largeTitle)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Books")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(
                        "Add Book",
                        destination: { AddBook(appData: appData) }
                    )
                }
            }
        }
    }

}

// Listing 12-3: Sending notifications
struct AddBook: View {

    var appData: NotificationData

    @Environment(\.dismiss) var dismiss
    @State private var titleInput: String = ""

    var body: some View {
        VStack {
            HStack {
                Text("Title")
                TextField("Insert title", text: $titleInput)
                    .textFieldStyle(.roundedBorder)
            }

            HStack {
                Spacer()
                Button("Save") {
                    let title = titleInput.trimmingCharacters(in: .whitespaces)
                    if !title.isEmpty {
                        addValue(title: title)
                        dismiss()
                    }
                }
                .buttonStyle(.borderedProminent)
            }

            Spacer()
        }
        .padding()
        .navigationBarTitle("Add Book")
    }

    func addValue(title: String) {
        appData.titles.append(title)

        let center = NotificationCenter.default
        let name = Notification.Name("Update Data")
        
        // Listing 12-4: Adding information to the notification
        let info = ["type": title]
        
        center.post(name: name, object: nil, userInfo: info)
    }

}

#Preview {
    UI_12_2_View()
}
