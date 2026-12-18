//
//  PL_4_71_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import SwiftUI
import Playgrounds

struct PL_4_71_View: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_71_View()
}

// Listing 4-71: Sorting the elements of an array in a custom order
#Playground {
    
    var fruits = ["Apple", "Raspberry", "Banana", "Grape"]
    var newArray = fruits.sorted(by: >)
    print(newArray[0])  // "Raspberry"
    
}
