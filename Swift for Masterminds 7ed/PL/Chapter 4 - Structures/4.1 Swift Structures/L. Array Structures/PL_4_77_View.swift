//
//  PL_4_77_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_77_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_77_View()
}

// Listing 4-77: Getting the index of a value that meets a condition
#Playground {

    let ages = [32, 540, 12, 27, 54]

    let firstIndex = ages.firstIndex(where: { value in value < 30 })
    let firstValue = ages.first(where: { value in value < 30 })

    if firstIndex != nil && firstValue != nil {
        print("First value is: \(firstValue!)")  // "First value is: 12"
        print("First value is at index: \(firstIndex!)")  // "First value is at index: 2"
    }

}
