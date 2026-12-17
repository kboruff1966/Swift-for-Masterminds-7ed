//
//  PL_4_3_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_4_3_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_3_View()
}

// Listing 4-3: Assigning new values to the properties of a structure
#Playground {

    struct Item {
        var name = "Not defined"
        var price = 0.0
    }

    var purchase = Item()

    purchase.name = "Lamps"
    purchase.price = 10.50

    print("Product: \(purchase.name) $ \(purchase.price)")
    // "Product: Lamps $ 10.5"

}
