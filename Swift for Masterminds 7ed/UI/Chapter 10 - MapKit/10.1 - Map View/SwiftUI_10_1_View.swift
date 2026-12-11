//
//  SwiftUI_10_1_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 11/26/26.
//

import MapKit
import SwiftUI

// Listing 10-1: Displaying a map
struct SwiftUI_10_1_View: View {

    var body: some View {
        Map()
        
            // Listing 10-2: Displaying a hybrid map
            // .mapStyle(.hybrid)
        
            // Listing 10-3: Selecting points of interest
            .mapStyle(.standard(pointsOfInterest: .including([.cafe])))
            .ignoresSafeArea()
    }
}

#Preview {
    SwiftUI_10_1_View()
}
