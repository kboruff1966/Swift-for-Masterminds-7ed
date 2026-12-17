//
//  PL_4_39_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_39_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_39_View()
}

// Listing 4-39: Removing a character
#Playground {

    var text = "Hello World"

    if let index = text.firstIndex(of: " ") {
        text.remove(at: index)
        print("New string is \(text)")  // "New string is HelloWorld"
    }
}
