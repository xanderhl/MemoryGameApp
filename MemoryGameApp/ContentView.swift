//
//  ContentView.swift
//  MemoryGameApp
//
//  Created by Xander Lollis on 3/7/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CardGameViewModel()

    var body: some View {
        GeometryReader { geometry in
            let isLandscape = geometry.size.width > geometry.size.height

            ZStack {
                Color.blue.opacity(0.2)
                    .ignoresSafeArea()

                Group {
                    if isLandscape {
                        HStack(spacing: 16) {
                            createCardGrid(screenSize: geometry.size, isLandscape: true)

                            ControlPanel(viewModel: viewModel)
                                .frame(width: 220)
                        }
                        .padding()
                    } else {
                        VStack(spacing: 16) {
                            createCardGrid(screenSize: geometry.size, isLandscape: false)
                            ControlPanel(viewModel: viewModel)
                        }
                        .padding()
                    }
                }
                .animation(.spring(), value: isLandscape)
            }
        }
    }

    private func createCardGrid(screenSize: CGSize, isLandscape: Bool) -> some View {
        let minimumWidth: CGFloat = isLandscape ? 100 : 80
        let columns = [
            GridItem(.adaptive(minimum: minimumWidth), spacing: 8)
        ]

        return ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(viewModel.cards) { card in
                    CardView(viewModel: viewModel, card: card)
                        .aspectRatio(2/3, contentMode: .fit)
                        .padding(4)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
