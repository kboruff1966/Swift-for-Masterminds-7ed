//
//  WebContentData.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/12/26.
//

import SwiftUI
import WebKit

@MainActor
@Observable
public class WebContentData {

    public var webContent: String = ""
    public var buttonDisabled: Bool = false

    public init() {}

    public func loadWeb() async {

        buttonDisabled = true
        let session = URLSession.shared
        let webURL = URL(string: "https://www.yahoo.com")

        do {
            
            let (data, response) = try await session.data(from: webURL!)
            
            guard let resp = response as? HTTPURLResponse else {
                return
            }

            let status = resp.statusCode
            guard status == 200 else {
                print("Status Error: \(status)")
                return
            }

            if let content = String(
                data: data,
                encoding: String.Encoding.utf8
            ) {
                await MainActor.run {
                    webContent = content
                    buttonDisabled = false
                }
                print(content)
            }
        } catch {
            print("Error: \(error)")
        }
    }

}
