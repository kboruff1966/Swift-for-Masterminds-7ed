//
//  UI_6_26_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 11/16/26.
//

import MyLibrary
import SwiftUI

struct UI_6_26_View: View {

    @State private var appData = ApplicationData.shared

    var body: some View {
        VStack {
            TextField("Insert your Name", text: $appData.inputMessage)
                .textFieldStyle(.roundedBorder)
            TextField("Insert Address", text: $appData.inputAddress)
                .textFieldStyle(.roundedBorder).focusedValue(
                    \.address,
                    appData.inputAddress
                )
            Spacer()
        }
        .padding()
    }

}

#Preview {
    UI_6_26_View()
}
