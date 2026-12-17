//
//  Listing_4_2_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 9/24/26.
//

import Playgrounds
import SwiftUI

struct PL_4_2_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_2_View()
}

// Listing 4-2: Declaring a variable of type Item
#Playground {

    struct Item {
        var name = "Not defined"
        var price = 0.0
    }

    var purchase = Item()
}
