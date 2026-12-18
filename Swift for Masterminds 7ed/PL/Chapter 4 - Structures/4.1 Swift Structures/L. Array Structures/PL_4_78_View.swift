//
//  PL_4_78_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_78_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_78_View()
}

// Listing 4-78: Working with a range of indexes
#Playground {

    var ages = [12, 32, 540, 27, 54]
    let listIndexes = ages.indices(where: { $0 < 30 })

    for value in ages[listIndexes] {
        print(value)
    }
    
    ages.removeSubranges(listIndexes)
    print(ages)  // [32, 540, 54]

}
