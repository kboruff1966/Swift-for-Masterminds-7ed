//
//  PL_4_18_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_4_18_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_18_View()
}

// Listing 4-18: Using a different name for the parameter of the set() method
#Playground {

    struct Price {
        
        var USD: Double
        var ratetoCAD: Double
        var ratetoUSD: Double

        var canadians: Double {
            get {
                USD * ratetoCAD
            }
            set(CAD) {
                USD = CAD * ratetoUSD
            }
        }
    }

    var purchase = Price(USD: 11, ratetoCAD: 1.29, ratetoUSD: 0.7752)
}
