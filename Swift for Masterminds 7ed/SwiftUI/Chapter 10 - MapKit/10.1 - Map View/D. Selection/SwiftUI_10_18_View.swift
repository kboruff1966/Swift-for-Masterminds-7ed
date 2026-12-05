//
//  SwiftUI_10_18_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/2/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-18: Opening a sheet with additional information
struct SwiftUI_10_18_View: View {

    @State private var mapData = MapData()
    @State private var selectedItem: MapSelection<MKMapItem>?
    @State private var showCallout = false

    var body: some View {
        Map(position: $mapData.cameraPos, selection: $selectedItem) {
            ForEach(mapData.listLocations, id: \.self) { place in
                Marker(item: place)
                    .tag(MapSelection(place))
            }
        }
        .onMapCameraChange(frequency: .onEnd) { context in
            mapData.cameraPos = .region(context.region)
            Task {
                await mapData.findPlaces()
            }
        }
        .onChange(
            of: selectedItem,
            { old, value in
                if value != nil {
                    showCallout = true
                }
            }
        )
        .mapItemDetailSheet(
            isPresented: $showCallout,
            item: selectedItem?.value,
            displaysMap: true
        )
    }

}

#Preview {
    SwiftUI_10_18_View()
}
