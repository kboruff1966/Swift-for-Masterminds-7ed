//
//  File.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/5/26.
//

import FoundationModels
import SwiftUI

#if os(macOS)
    import AppKit
#else
    import UIKit
#endif

@Observable
public class LanguageModelData {

    public var response: AttributedString = ""
    public var prompt: String = ""

    @ObservationIgnored public var session: LanguageModelSession

    public init() {

        let instructions = Instructions {
            "You are a skilled writer of horror fiction"
            "You speak as if you were obsessed with the genre"
            "Provide succinct responses"
        }

        session = LanguageModelSession(instructions: instructions)
    }

    public func sendPrompt() async {

        do {
            let answer = try await session.respond(to: prompt)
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
