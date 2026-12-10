//
//  MapData.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import SwiftUI

// used in Chapter 10 - Maps
@MainActor
@Observable
public final class MapData {

    // MARK: - Default Locations

    /// Detroit, MI
    public static let detroit = CLLocationCoordinate2D(
        latitude: 42.3390,
        longitude: -83.0485
    )

    /// New York, NY (Central Park South)
    public static let newYork = CLLocationCoordinate2D(
        latitude: 40.7637825011971,
        longitude: -73.9731328627541
    )

    /// Home
    public static let home = CLLocationCoordinate2D(
        latitude: 28.69650,
        longitude: -81.25780
    )

    /// Work
    public static let work = CLLocationCoordinate2D(
        latitude: 28.61379,
        longitude: -81.43218
    )

    /// Garden City, MI
    public static let gardenCity = CLLocationCoordinate2D(
        latitude: 42.32559,
        longitude: -83.33088
    )

    // MARK: - Camera

    public var cameraPos: MapCameraPosition = .automatic
    public var cameraBounds: MapCameraBounds
    public var openView: Bool = false
    public var lookScene: MKLookAroundScene?
    public var route: MKRoute?

    public var lastLocation = CLLocation()
    public var isAuthorized: Bool = false

    // MARK: - Search

    public var listLocations: [MKMapItem] = []

    /// - Parameters:
    ///   - coordinates: The initial center of the map.
    ///   - regionMeters: Width and height (in meters) of the initial region,
    ///     which also limits how far the camera center can move.
    ///   - minimumDistance: Closest the camera can zoom in, in meters.
    ///   - maximumDistance: Farthest the camera can zoom out, in meters.
    public init(
        coordinates: CLLocationCoordinate2D = MapData.newYork,
        regionMeters: CLLocationDistance = 1000,
        minimumDistance: CLLocationDistance = 200,
        maximumDistance: CLLocationDistance = 1000
    ) {

        let region = MKCoordinateRegion(
            center: coordinates,
            latitudinalMeters: regionMeters,
            longitudinalMeters: regionMeters
        )

        cameraPos = MapCameraPosition.region(region)

        cameraBounds = MapCameraBounds(
            centerCoordinateBounds: region,
            minimumDistance: minimumDistance,
            maximumDistance: maximumDistance
        )
    }

    public func requestAuthorization() {
        Task {
            do {
                let updates = CLLocationUpdate.liveUpdates()
                for try await update in updates {
                    if let loc = update.location {
                        lastLocation = loc
                        if !isAuthorized {
                            let coordinates = CLLocationCoordinate2D(
                                latitude: loc.coordinate.latitude,
                                longitude: loc.coordinate.longitude
                            )
                            let region = MKCoordinateRegion(
                                center: coordinates,
                                latitudinalMeters: 1000,
                                longitudinalMeters: 1000
                            )
                            cameraPos = MapCameraPosition.region(region)
                            isAuthorized = true
                        }
                    } else {
                        checkErrors(update: update)
                    }
                }
            } catch {
                print("Error: \(error)")
            }
        }

        func checkErrors(update: CLLocationUpdate) {
            
            if update.authorizationDeniedGlobally {
                print("Error: Authorization denied globally")
                isAuthorized = false
            } else if update.authorizationDenied {
                print("Error: Authorization denied")
                isAuthorized = false
            } else if update.authorizationRestricted {
                print("Error: Authorization restricted")
                isAuthorized = false
            } else if update.accuracyLimited {
                print("Error: Accuracy limited")
                isAuthorized = false
            } else if update.insufficientlyInUse {
                print("Error: Insufficientrly in use")
                isAuthorized = false
            }
        }
    }

    public func findPlaces(search: String = "Pizza") async {

        if let region = cameraPos.region {

            let request = MKLocalSearch.Request()

            request.naturalLanguageQuery = search
            request.region = region

            let search = MKLocalSearch(request: request)

            if let results = try? await search.start() {
                listLocations = results.mapItems
            }
        }
    }

    public func lookAround() {

        if let region = cameraPos.region {

            Task {
                let request = MKLookAroundSceneRequest(
                    coordinate: region.center
                )

                if let scene = try? await request.scene {
                    lookScene = scene
                    openView = true
                }
            }
        }
    }

    public func calculateRoute() {

        cameraPos = .automatic

        let coordOrigin = CLLocation(
            latitude: 40.7637825011971,
            longitude: -73.9731328627541
        )

        let origin = MKMapItem(location: coordOrigin, address: nil)

        let coordDestination = CLLocation(
            latitude: 40.7523809365088,
            longitude: -73.9778321046893
        )

        let destination = MKMapItem(location: coordDestination, address: nil)

        let request = MKDirections.Request()
        request.source = origin
        request.destination = destination
        request.requestsAlternateRoutes = false

        Task {
            let directions = MKDirections(request: request)
            if let results = try? await directions.calculate() {
                let routes = results.routes
                route = routes.first!
            }
        }
    }

    public func findLocation(location: CLLocation) async -> String {

        if let request = MKReverseGeocodingRequest(location: location) {

            let mapitems = try? await request.mapItems
            if let address = mapitems?.first?.address {
                return address.fullAddress
            }
        }

        return "Address not found"
    }

    public func findLocation(address: String) async {

        if let request = MKGeocodingRequest(addressString: address) {
            do {
                let mapitems = try await request.mapItems
                if let mapitem = mapitems.first {

                    let coordinates = CLLocationCoordinate2D(
                        latitude: mapitem.location.coordinate.latitude,
                        longitude: mapitem.location.coordinate.longitude
                    )

                    let region = MKCoordinateRegion(
                        center: coordinates,
                        latitudinalMeters: 1000,
                        longitudinalMeters: 1000
                    )

                    cameraPos = MapCameraPosition.region(region)
                }
            } catch {
                print("Address not found \(error)")
            }
        }
    }

}
