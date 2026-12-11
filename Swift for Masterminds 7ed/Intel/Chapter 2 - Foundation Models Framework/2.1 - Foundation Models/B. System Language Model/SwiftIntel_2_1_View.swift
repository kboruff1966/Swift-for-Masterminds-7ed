//
//  SwiftIntel_2_1_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/5/26.
//

import FoundationModels
import SwiftUI

// Listing 2-1: Prompting the model
struct SwiftIntel_2_1_View: View {

    @State private var session = LanguageModelSession()
    @State private var response = ""

    var body: some View {
        VStack {
            Button("Send") {

                let prompt = "Write a paragraph describing a unicorn"

                Task {
                    do {
                        let answer = try await session.respond(to: prompt)
                        response = answer.content
                    } catch {
                        response = "Error accessing the model: \(error)"
                    }
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(session.isResponding)

            Text(response)
                .font(Font.system(size: 18))
                .padding()
            
            Spacer()

        }
        .padding()
    }

}

#Preview {
    SwiftIntel_2_1_View()
}
