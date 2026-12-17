//
//  PL_4_37_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_37_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_37_View()
}

// Listing 4-37: Getting the next index
#Playground {

    var text = "John"
    let start = text.startIndex
    var next = text.index(after: start)

    // "Second letter is o"
    print("Second letter is \(text[next])")
}
