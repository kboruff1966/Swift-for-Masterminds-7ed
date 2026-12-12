//
//  UI_11_10_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/12/26.
//

import MyLibrary
import SwiftUI

// Listing 11-10: Displaying the document's content
struct UI_11_10_View: View {

    @State private var appData = WebContentData()

    var body: some View {
        VStack {
            Button("Load Web") {
                Task {
                    await appData.loadWeb()
                }
            }
            .disabled(appData.buttonDisabled)

            Text("Total Characters: \(appData.webContent.count)")
                .padding()

            Spacer()
        }
        .padding()
    }
}

#Preview {
    UI_11_10_View()
}
