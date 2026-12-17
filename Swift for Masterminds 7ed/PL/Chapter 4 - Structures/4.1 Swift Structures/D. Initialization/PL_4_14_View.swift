//
//  PL_4_14_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_4_14_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_14_View()
}

// Listing 4-14: Declaring multiple init() methods
#Playground {

    struct Price {
        var USD: Double
        var CAD: Double

        init(americans: Double) {
            USD = americans
            CAD = USD * 1.29
        }

        init(canadians: Double) {
            CAD = canadians
            USD = CAD * 0.7752
        }
    }

    var myprice = Price(canadians: 5)
}
