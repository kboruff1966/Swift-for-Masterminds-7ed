//
//  PL_4_32_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_32_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_32_View()
}

// Listing 4-32: Using range operators in a switch statement
#Playground {

    let age = Int.random(in: 2...80)

    let destination =
        switch age {
        case 2...4:
            "Day Care"
        case 5...11:
            "Elementary School"
        case 12...17:
            "High School"
        case 18...21:
            "College"
        case 22...61:
            "Work"
        case 62...:
            "Retirement"
        default:
            "Breastfeeding"
        }

    print(
        "You have to go to \"\(destination)\" because you're \(age) years old."
    )
}
