//
//  JsonDocumentData.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/12/26.
//

import SwiftUI
import WebKit

public struct Post: Codable, Identifiable {
    public var id: Int
    public var userId: Int
    public var title: String
    public var body: String
}

@MainActor
@Observable
public class JsonDocumentData {

    public var listOfPosts: [Post] = []

    public init() {
        Task {
            await loadJSON()
        }
    }

    public func loadJSON() async {
        
        let session = URLSession.shared
        let webURL = URL(string: "https://jsonplaceholder.typicode.com/posts")

        do {
            
            let (data, response) = try await session.data(from: webURL!)
            
            guard let resp = response as? HTTPURLResponse else {
                return
            }
            
            let status = resp.statusCode
            guard status == 200 else {
                print("Error: \(status)")
                return
            }
            
            let decoder = JSONDecoder()
            guard let posts = try? decoder.decode([Post].self, from: data) else {
                return
            }
            
            await MainActor.run {
                listOfPosts = posts
            }
            
        } catch {
            print("Error: \(error)")
        }
    }
}
