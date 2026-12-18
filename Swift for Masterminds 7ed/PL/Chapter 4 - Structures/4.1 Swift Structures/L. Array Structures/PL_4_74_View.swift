//
//  PL_4_74_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_74_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_74_View()
}

// Listing 4-74: Getting the largest element
#Playground {

    let ages = [32, 540, 12, 27]

    guard let older = ages.max() else {
        return
    }

    let digits = String(older)
    print("The maximum age is \(digits.count) digits long")  // "The maximum age is 3 digits long"

}
