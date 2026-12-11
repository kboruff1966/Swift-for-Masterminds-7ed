//
//  SalesDataTests.swift
//  ProductSales
//

import Foundation
import Testing
@testable import ProductSales

@MainActor
struct SalesDataTests {

    let products = SalesData().sales

    @Test func containsBagelsAndBrownies() {
        #expect(products.map(\.name) == ["Bagels", "Brownies"])
    }

    @Test func bagelsTotalSales() throws {
        // #require stops the test here if the value is nil.
        let bagels = try #require(products.first { $0.name == "Bagels" })
        let total = bagels.sales.reduce(0) { $0 + $1.amount }

        #expect(bagels.sales.count == 7)
        #expect(total == 67)
    }

    @Test func allSalesAreInThePast() {
        let now = Date()
        for product in products {
            #expect(product.sales.allSatisfy { $0.date < now })
        }
    }
}
