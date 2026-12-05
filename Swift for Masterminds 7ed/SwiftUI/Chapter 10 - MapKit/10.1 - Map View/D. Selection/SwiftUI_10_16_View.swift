//
//  SwiftUI_10_16_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/2/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-16: Selecting markers
struct SwiftUI_10_16_View: View {

    @State private var mapData = MapData(coordinates: MapData.gardenCity)
    @State private var selectedItem: MapSelection<MKMapItem>?

    var body: some View {
        Map(position: $mapData.cameraPos, selection: $selectedItem) {
            ForEach(mapData.listLocations, id: \.self) { place in
                Marker(item: place)
                    .tag(MapSelection(place))
            }
            // Listing 10-17: Showing a callout with additional information
            .mapItemDetailSelectionAccessory(.callout)
        }
        .onMapCameraChange(frequency: .onEnd) { context in

            if selectedItem == nil {
                mapData.cameraPos = .region(context.region)
                Task {
                    await mapData.findPlaces()
                }
            }
        }
        .onChange(
            of: selectedItem,
            { old, value in
                if let item = value?.value {
                    print(item.name ?? "Undefined")
                    print(item.phoneNumber ?? "Undefined")
                    print(item.addressRepresentations?.cityName ?? "Undefined")
                }
            }
        )
    }

}

#Preview {
    SwiftUI_10_16_View()
}
