//
//  PL_4_1_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_4_1_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_1_View()
}

// Listing 4-1: Defining a structure
#Playground {

    struct Item {
        var name: String = "Not defined"
        var price: Double = 0
    }

}
