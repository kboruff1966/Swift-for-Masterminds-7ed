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

}
