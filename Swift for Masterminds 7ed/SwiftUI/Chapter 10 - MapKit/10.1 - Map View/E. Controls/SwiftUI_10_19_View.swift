//
//  SwiftUI_10_19_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/4/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-19: Displaying map controls
struct SwiftUI_10_19_View: View {

    @State private var mapData = MapData()

    var body: some View {
        Map(position: $mapData.cameraPos)
            .mapControls {
                MapCompass()
                MapScaleView()
                MapPitchToggle()
            }
            .mapControlVisibility(.visible)
    }
}

#Preview {
    SwiftUI_10_19_View()
}
