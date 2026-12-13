//
//  UI_12_8_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/13/26.
//

import SwiftUI

// Listing 12-8: Scrolling the interface to make room for the keyboard
struct UI_12_8_View: View {

    @FocusState private var focusTitle: Bool
    @State private var inputTitle = ""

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
    }
}

#Preview {
    UI_12_8_View()
}
