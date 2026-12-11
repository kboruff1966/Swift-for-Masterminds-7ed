//
//  UI_5_5_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 10/17/26.
//

import BookData1
import SwiftUI

/// Listing 5-5: Grouping multiple related buttons
struct UI_5_5_View: View {

    @Environment(BookData.self) private var appData

    var body: some View {
        NavigationStack {
            List(appData.books) { book in
                BookView(book: book)
            }
            .navigationTitle(Text("Books"))
            .toolbar {
                ToolbarItemGroup(placement: .automatic) {
                    Button(
                        "Save",
                        systemImage: "square.and.arrow.up",
                        action: { print("Share") }
                    )
                    Button(
                        "Send",
                        systemImage: "envelope",
                        action: { print("Send Message") }
                    )
                }
            }
        }
    }
}

#Preview {
    UI_5_5_View()
        .environment(BookData.shared)
}
