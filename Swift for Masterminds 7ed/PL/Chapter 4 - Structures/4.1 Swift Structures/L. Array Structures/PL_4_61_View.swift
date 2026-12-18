//
//  PL_4_61_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import SwiftUI
import Playgrounds

struct PL_4_61_View: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_61_View()
}

// Listing 4-61: Casting arrays of type ArraySlice
#Playground {
    
    var fruits = ["Banana", "Orange", "Apple", "Cherry"]
    var someFruits = fruits[0..<2]  // ["Banana", "Orange"]
    
    var newArray = Array(someFruits)
    
}
