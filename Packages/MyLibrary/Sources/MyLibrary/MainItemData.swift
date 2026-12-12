//
//  FoodData.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 10/9/26.
//

import SwiftUI

public struct MainItems: Identifiable {

    public let id = UUID()

    public var name: String
    public var options: [MainItems]?
}

@MainActor
@Observable
public class MainItemData {

    public var items: [MainItems] = [
        MainItems(
            name: "Food",
            options: [
                MainItems(name: "Oatmeal"),
                MainItems(name: "Bagels"),
                MainItems(name: "Brownies"),

                MainItems(
                    name: "Cheese",
                    options: [
                        MainItems(name: "Roquefort"),
                        MainItems(name: "Mozzarella"),
                        MainItems(name: "Cheddar"),
                    ]
                ),
                MainItems(name: "Cookies"),
                MainItems(name: "Donuts"),
            ]
        ),
        MainItems(
            name: "Beverages",
            options: [
                MainItems(name: "Coffee"),
                MainItems(name: "Juice"),
                MainItems(name: "Lemonade"),
            ]
        ),
    ]

    public static let shared: MainItemData = MainItemData()

    private init() {

    }
}
