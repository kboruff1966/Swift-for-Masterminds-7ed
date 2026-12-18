//
//  PL_4_55_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_55_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_55_View()
}

// Listing 4-55: Adding and removing elements
#Playground {

    var fruits = ["Banana", "Orange"]

    fruits.append("Apple")  // ["Banana", "Orange", "Apple"]
    fruits.removeFirst()  // "Banana"
    fruits.insert("Pear", at: 1)  // ["Orange", "Pear", "Apple"]
    fruits.insert(contentsOf: ["Cherry", "Peach"], at: 2)  // ["Orange", "Pear", "Cherry", "Peach", "Apple"]

}
