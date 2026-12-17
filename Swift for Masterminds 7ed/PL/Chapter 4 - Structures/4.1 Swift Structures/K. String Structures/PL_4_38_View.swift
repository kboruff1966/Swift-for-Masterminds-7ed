//
//  PL_4_38_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_38_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_38_View()
}

// Listing 4-38: Inserting a character in a string
#Playground {

    var text = "Hello World"
    text.insert("!", at: text.endIndex)
    
    print("New string is \(text)")  // "New string is Hello World!"

}
