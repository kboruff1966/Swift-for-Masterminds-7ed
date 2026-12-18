//
//  PL_4_59_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_59_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_59_View()
}

// Listing 4-59: Changing the order of the elements of an array
#Playground {

    var fruits = ["Banana", "Orange", "Apple"]
    fruits = fruits.shuffled()
    
    print(fruits)  // e.g., ["Orange", "Apple", "Banana"]

}
