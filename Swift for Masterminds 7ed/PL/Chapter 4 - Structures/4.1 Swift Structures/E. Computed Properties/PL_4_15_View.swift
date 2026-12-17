//
//  PL_4_15_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_4_15_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_15_View()
}

// Listing 4-15: Declaring computed properties
#Playground {

    struct Price {

        var USD: Double
        var ratetoCAD: Double

        var canadians: Double {
            return USD * ratetoCAD
        }
    }

    var purchase = Price(USD: 11, ratetoCAD: 1.29)
    print("Price in CAD: \(purchase.canadians)")  // "Price in CAD: 14.19"

}
