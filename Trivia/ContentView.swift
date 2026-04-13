//
//  ContentView.swift
//  Trivia
//
//  Created by Ryan Ferguson on 4/10/26.
//

import SwiftUI

struct ContentView: View {
    @State private var questions: [Question] = []
    
    var body: some View {
        NavigationStack {
            List(questions.indices, id: \.self) { index in
                NavigationLink(questions[index].question) {
                    QuestionView(question: $questions[index])
                }
            }
            .navigationTitle("Trivvey")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        questions.shuffle()
                    }
                    label: {
                        Image(systemName: "shuffle")
                    }
                }
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            questions = try! JSONDecoder().decode([Question].self, from: data)
        }
    }
}
#Preview {
    ContentView()
}
