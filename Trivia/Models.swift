//
//  Models.swift
//  Trivia
//
//  Created by Ryan Ferguson on 4/12/26.
//

import SwiftUI

struct Question: Codable {
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
}
extension Question: Identifiable {
    var id: String { question }
}
