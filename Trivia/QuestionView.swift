//
//  QuestionView.swift
//  Trivia
//
//  Created by Ryan Ferguson on 4/12/26.
//

import SwiftUI

struct QuestionView: View {
    @Binding var question: Question
    @State private var selected: String? = nil

    var choices: [(letter: String, text: String)] {
        [("A", question.A), ("B", question.B),
         ("C", question.C), ("D", question.D)]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(question.question)
                .font(.headline)
                .padding(.bottom, 8)

            ForEach(choices, id: \.letter) { choice in
                Button {
                    selected = choice.letter
                } label: {
                    HStack {
                        Text("\(choice.letter).  \(choice.text)")
                            .foregroundStyle(.primary)
                        Spacer()
                        if let selected, selected == choice.letter {
                            Image(systemName: choice.letter == question.answer
                                  ? "checkmark.circle.fill"
                                  : "x.circle.fill")
                            .foregroundStyle(choice.letter == question.answer
                                             ? .green : .red)
                        }
                    }
                    .padding()
                    .background(backgroundColor(for: choice.letter))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Question")
        .navigationBarTitleDisplayMode(.inline)
    }

    func backgroundColor(for letter: String) -> Color {
        guard let selected else { return Color(.secondarySystemBackground) }
        if letter == question.answer { return .green.opacity(0.2) }
        if letter == selected { return .red.opacity(0.2) }
        return Color(.secondarySystemBackground)
    }
}
