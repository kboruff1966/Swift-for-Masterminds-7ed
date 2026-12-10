//
//  SwiftUI_10_26_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-26: Determining a location on a map
struct SwiftUI_10_26_View: View {

    @State private var mapData = MapData()
    @State private var location: CLLocationCoordinate2D?

    var body: some View {
        MapReader { reader in
            Map(position: $mapData.cameraPos)
                .onTapGesture { coordinates in
                    if let mapCoordinates = reader.convert(
                        coordinates,
                        from: .local
                    ) {
                        location = mapCoordinates
                    }
                }
        }
        .safeAreaInset(edge: .bottom) {
            
            if let location {
                Text("\(location.latitude) | \(location.longitude)")
                    .padding()
                    .glassEffect(.regular)
            } else {
                Text("Tap to select location")
                    .padding()
                    .glassEffect(.regular)
            }
        }
    }

}

#Preview {
    SwiftUI_10_26_View()
}
