//
//  PL_4_70_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_70_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_70_View()
}

// Listing 4-70: Sorting the elements of an array
#Playground {

    var fruits = ["Blueberry", "Apple", "Banana"]
    let basket = fruits.sorted()
    print(basket)  // ["Apple", "Banana", "Blueberry"] 
}
