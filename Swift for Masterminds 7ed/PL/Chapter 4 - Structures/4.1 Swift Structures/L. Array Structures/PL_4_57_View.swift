//
//  PL_4_57_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_57_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_57_View()
}

// Listing 4-57: Finding if an element meets a condition
#Playground {

    var list = [55, 12, 32, 5, 9]
    let found = list.contains { $0 > 60 }
    print(found)  // false

}
