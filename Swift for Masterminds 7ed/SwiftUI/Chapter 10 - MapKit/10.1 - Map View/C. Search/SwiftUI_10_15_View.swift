//
//  SwiftUI_10_15_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/2/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-15: Searching for places
struct SwiftUI_10_15_View: View {

    @State private var mapData = MapData(coordinates: MapData.newYork)

    var body: some View {
        Map(position: $mapData.cameraPos) {
            ForEach(mapData.listLocations, id: \.self) { place in
                Marker(item: place)
            }
        }
        .onMapCameraChange(frequency: .onEnd) { context in
            mapData.cameraPos = .region(context.region)
            Task {
                await mapData.findPlaces()
            }
        }
    }
}

#Preview {
    SwiftUI_10_15_View()
}
