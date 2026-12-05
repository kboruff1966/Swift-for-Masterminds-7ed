//
//  File.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/5/26.
//

import FoundationModels
import SwiftUI

@Observable
public class LanguageModelData {

    public var response: AttributedString = ""
    public var prompt: String = ""

    @ObservationIgnored public var session = LanguageModelSession()

    @MainActor
    public static let shared: LanguageModelData = LanguageModelData()
    private init() {}

    public func sendPrompt() async {
        do {

            let complexPrompt = Prompt {
                prompt
                if prompt.contains("cat") {
                    "Mention that the cat is wearing a hat"
                }
                "Write the text in short sentences"
            }
            
            let answer = try await session.respond(to: complexPrompt)

            // Add response to chat box
            var newResponse = AttributedString("\(answer.content)\n\n")

            newResponse.font = .system(size: 16, weight: .regular)
            response.append(newResponse)

        } catch {
            response.append(
                AttributedString("Error accessing the model: \(error)\n\n")
            )
        }
        prompt = ""
    }
}
