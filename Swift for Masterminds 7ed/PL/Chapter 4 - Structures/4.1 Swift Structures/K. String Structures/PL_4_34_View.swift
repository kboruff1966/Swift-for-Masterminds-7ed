//
//  PL_4_34_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_34_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_34_View()
}

// Listing 4-34: Converting a number into a string
#Playground {

    var age = String(44)
    var mytext = "Total digits \(age.count)"  // "Total digits 2"

}
