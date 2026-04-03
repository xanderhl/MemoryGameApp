//
//  Card.swift
//  MemoryGameApp
//
//  Created by Xander Lollis on 3/7/26.
//
import SwiftUI

struct Card: Identifiable {
    let id = UUID()
    var isFaceUp: Bool = false
    var isMatched: Bool = false
    let content: String
    var position: CGFloat = 0
}
