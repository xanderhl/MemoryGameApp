//
//  ControlPanel.swift
//  MemoryGameApp
//
//  Created by Xander Lollis on 3/7/26.
//

import SwiftUI

struct ControlPanel: View {
    @ObservedObject var viewModel: CardGameViewModel

    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text("Score: \(viewModel.score)")
                    .font(.headline)

                Spacer()

                Text("Moves: \(viewModel.moves)")
                    .font(.headline)
            }

            HStack {
                Button("New Game") {
                    withAnimation(.spring()) {
                        viewModel.startNewGame()
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Shuffle") {
                    withAnimation(.spring()) {
                        viewModel.shuffleCards()
                    }
                }
                .buttonStyle(.bordered)
            }

            if viewModel.gameOver {
                Text("Game Over!")
                    .font(.title)
                    .foregroundColor(.green)
                    .fontWeight(.bold)
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .shadow(radius: 5)
    }
}
