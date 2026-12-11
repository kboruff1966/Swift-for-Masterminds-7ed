//
//  UI_2_14_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 10/26/26.
//

import SwiftUI

/// Listing 2-14: Using custom fonts
struct UI_2_14_View: View {
    var body: some View {
        Text("Hello World")
            .font(Font.custom("Horsepower-Regular", size: 50))
    }
}

#Preview {
    UI_2_14_View()
}
