//
//  UI_12_7_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/13/26.
//

import SwiftUI

// Listing 12-7: Interface to test the keyboard
struct UI_12_7_View: View {

    @FocusState private var focusTitle: Bool
    @State private var inputTitle = ""

    var body: some View {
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

#Preview {
    UI_12_7_View()
}
