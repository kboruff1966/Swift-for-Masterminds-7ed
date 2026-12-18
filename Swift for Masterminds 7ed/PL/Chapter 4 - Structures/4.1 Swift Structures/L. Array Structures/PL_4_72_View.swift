//
//  PL_4_72_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_72_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_72_View()
}

// Listing 4-72: Sorting an array of integers
#Playground {

    var numbers = [55, 12, 32, 5, 9]
    var newArray = numbers.sorted(by: <)
    print(newArray[0])  // 5
}
