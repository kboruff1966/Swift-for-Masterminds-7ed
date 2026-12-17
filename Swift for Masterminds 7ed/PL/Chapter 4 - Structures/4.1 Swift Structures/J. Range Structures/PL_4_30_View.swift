//
//  PL_4_30_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 9/25/26.
//

import Playgrounds
import SwiftUI

struct PL_4_30_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_30_View()
}

// Listing 4-30: Using for in to iterate over a range
#Playground {

    let total = (0...10).reduce(0, +)
    print("The total is \(total)")

    func clampedToExample() {

        let range = (1...10)
        let otherRange = (-5...5)
        let clampedTo = range.clamped(to: otherRange)
        print(clampedTo)
    }

    clampedToExample()
}
