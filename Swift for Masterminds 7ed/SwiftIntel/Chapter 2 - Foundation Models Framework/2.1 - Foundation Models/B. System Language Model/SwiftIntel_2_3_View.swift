//
//  SwiftIntel_2_3_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/5/26.
//

import FoundationModels
import MyLibrary
import SwiftUI

// Listing 2-3: Creating a chat box
struct SwiftIntel_2_3_View: View {

    @State private var appData = LanguageModelData.shared
    @State private var position = ScrollPosition(idType: String.self)

    var body: some View {

        VStack {
            ScrollView {
                Text(appData.response)
                    .padding()
                    .textSelection(.enabled)
                    .id("textID")
            }
            .frame(
                minWidth: 350,
                maxWidth: .infinity,
                minHeight: 300,
                alignment: .leading
            )
            .background(Color.gray.opacity(0.2)).clipShape(
                RoundedRectangle(cornerRadius: 12)
            )
            .scrollPosition($position)

            HStack {

                TextField("Insert Prompt", text: $appData.prompt)
                    .textFieldStyle(.roundedBorder)
                    .disabled(appData.session.isResponding)

                Button("Send") {
                    Task {

                        if !appData.prompt.isEmpty {
                            
                            // Insert prompt in chat box
                            var newPrompt = AttributedString(
                                "\(appData.prompt)\n\n"
                            )
                            
                            newPrompt.font = .system(size: 16, weight: .bold)

                            appData.response.append(newPrompt)
                            
                            // Send prompt to model
                            await appData.sendPrompt()
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(appData.session.isResponding)
            }
        }
        .padding()
        .onChange(of: appData.response) {
            position.scrollTo(edge: .bottom)
        }
    }

}

#Preview {
    SwiftIntel_2_3_View()
}
