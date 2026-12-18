//
//  PL_4_60_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_60_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_60_View()
}

// Listing 4-60: Reading a range of elements
#Playground {

    var fruits = ["Banana", "Orange", "Apple", "Cherry"]
    var someFruits = fruits[0..<2]  // ["Banana", "Orange"]

    print("The new selection has \(someFruits.count) fruits")
}
