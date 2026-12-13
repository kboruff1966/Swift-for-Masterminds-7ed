//
//  UI_12_10_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/13/26.
//

import MyLibrary
import SwiftUI

// Listing 12-10: Modifying the interface when the keyboard state changes
struct UI_12_10_View: View {

    @State private var appData = KeyboardNotificationData.shared

    @FocusState var focusTitle: Bool
    @State private var inputTitle: String = ""

    var body: some View {
        ScrollView {
            VStack {
                Image(.spot1)
                    .resizable()
                    .scaledToFit()

                HStack {
                    TextField("Insert Title", text: $inputTitle)
                        .textFieldStyle(.roundedBorder)
                        .focused($focusTitle)

                    Button("Save") {
                        inputTitle = ""
                        focusTitle = false
                    }
                    .buttonStyle(.borderedProminent)
                }

                Spacer()
            }
            .padding()
        }
        .offset(CGSize(width: 0, height: appData.scrollOffset))
    }

}

#Preview {
    UI_12_10_View()
}
