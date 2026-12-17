//
//  PL_4_36_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_36_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_36_View()
}

// Listing 4-36: Calculating a specific index
#Playground {

    let text = "Hello World"
    if !text.isEmpty {
        let newIndex = text.index(text.startIndex, offsetBy: 6)
        print("The character is \(text[newIndex])")  // "The character is W"
    }
}
