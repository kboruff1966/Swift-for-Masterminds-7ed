//
//  UI_10_7_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import Maps
import SwiftUI

// Listing 10-7: Disabling panning
struct UI_10_7_View: View {

    @State private var mapData = MapData()
    
    var body: some View {
        Map(position: $mapData.cameraPos, interactionModes: .zoom)
    }
}

#Preview {
    UI_10_7_View()
}
