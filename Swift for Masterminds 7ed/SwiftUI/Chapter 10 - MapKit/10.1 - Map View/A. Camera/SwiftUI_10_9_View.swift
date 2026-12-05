//
//  SwiftUI_10_9_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-9: Applying the boundaries to the map
struct SwiftUI_10_9_View: View {

    @State private var mapData = MapData()

    var body: some View {
        Map(
            position: $mapData.cameraPos,
            bounds: mapData.cameraBounds
        )
    }
}

#Preview {
    SwiftUI_10_9_View()
}
