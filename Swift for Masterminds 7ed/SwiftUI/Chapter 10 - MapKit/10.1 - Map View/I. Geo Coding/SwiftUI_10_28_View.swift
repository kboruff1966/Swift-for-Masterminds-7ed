//
//  SwiftUI_10_28_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-28: Allowing the user to select a location to find an address
struct SwiftUI_10_28_View: View {

    @State private var mapData = MapData()
    @State private var address = "No address found"

    var body: some View {
        ZStack {
            MapReader { reader in
                Map(position: $mapData.cameraPos)
                    .onTapGesture { coordinates in
                        if let mapCoordinates =
                            reader.convert(
                                coordinates,
                                from: .local
                            )
                        {
                            Task {
                                let location = CLLocation(
                                    latitude: mapCoordinates.latitude,
                                    longitude: mapCoordinates.longitude
                                )

                                address = await mapData.findLocation(
                                    location: location
                                )
                            }
                        }
                    }
            }

            VStack {

                Spacer()
                Text(address)
                    .padding()
                    .glassEffect(.regular)
            }
            .padding()
        }
    }

}

#Preview {
    SwiftUI_10_28_View()
}
