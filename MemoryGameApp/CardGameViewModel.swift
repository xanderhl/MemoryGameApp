//
//  CardGameViewModel.swift
//  MemoryGameApp
//
//  Created by Xander Lollis on 3/7/26.
//

import SwiftUI
import Combine

class CardGameViewModel: ObservableObject {
    @Published var cards: [Card] = []
    @Published var score: Int = 0
    @Published var moves: Int = 0
    @Published var matchedPairs: Int = 0
    @Published var gameOver: Bool = false

    private var firstSelectedCardIndex: Int? = nil

    init() {
        startNewGame()
    }

    func startNewGame() {
        let emojis = ["👀", "🔥", "👍", "😴", "🥳", "🥶", "😎", "⭐️"]

        var newCards: [Card] = []

        for emoji in emojis {
            newCards.append(Card(content: emoji))
            newCards.append(Card(content: emoji))
        }

        cards = newCards.shuffled()
        score = 0
        moves = 0
        matchedPairs = 0
        gameOver = false
        firstSelectedCardIndex = nil
    }

    func shuffleCards() {
        cards.shuffle()
    }

    func dealCards() {
        for index in cards.indices {
            cards[index].position = CGFloat(index)
        }
    }

    func selectCard(_ selectedCard: Card) {
        guard let selectedIndex = cards.firstIndex(where: { $0.id == selectedCard.id }) else {
            return
        }

        if cards[selectedIndex].isMatched || cards[selectedIndex].isFaceUp {
            return
        }

        if let firstIndex = firstSelectedCardIndex {
            cards[selectedIndex].isFaceUp = true
            moves += 1

            if cards[selectedIndex].content == cards[firstIndex].content {
                cards[selectedIndex].isMatched = true
                cards[firstIndex].isMatched = true
                matchedPairs += 1
                score += 2

                if matchedPairs == cards.count / 2 {
                    gameOver = true
                }
            } else {
                if score > 0 {
                    score -= 1
                }

                let previousFirstIndex = firstIndex
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    if !self.cards[previousFirstIndex].isMatched {
                        self.cards[previousFirstIndex].isFaceUp = false
                    }
                    if !self.cards[selectedIndex].isMatched {
                        self.cards[selectedIndex].isFaceUp = false
                    }
                }
            }

            firstSelectedCardIndex = nil
        } else {
            for index in cards.indices {
                if !cards[index].isMatched {
                    cards[index].isFaceUp = false
                }
            }

            cards[selectedIndex].isFaceUp = true
            firstSelectedCardIndex = selectedIndex
        }
    }
}
