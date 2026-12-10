//
//  SwiftUI_10_32_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-32: Requesting authorization and showing the user's location
struct SwiftUI_10_32_View: View {

    @State private var appData = MapData()

    var body: some View {
        Map(position: $appData.cameraPos) {
            if appData.isAuthorized {
                UserAnnotation()
            }
        }
        .mapControls {
            if appData.isAuthorized {
                MapUserLocationButton()
            }
        }
        .onAppear { appData.requestAuthorization() }
    }

}

#Preview {
    SwiftUI_10_32_View()
}
