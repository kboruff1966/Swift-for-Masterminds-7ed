//
//  PL_2_59_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_59_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_59_View()
}

// Listing 2-59: Comparing values with where
#Playground {

    var message = ""
    var ages = (10, 20)

    switch ages {
    case (let x, let y) where x > y:
        message = "Too young"
    case (let x, let y) where x == y:
        message = "The same age"
    case (let x, let y) where x < y:
        message = "Too old"  // "Too old"
    default:
        message = "Not found"
    }

}
