//
//  CardView.swift
//  MemoryGameApp
//
//  Created by Xander Lollis on 3/7/26.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var viewModel: CardGameViewModel
    let card: Card
    @State private var dragAmount: CGSize = .zero
    @State private var rotationAngle: Angle = .zero

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                CardBack
                CardFront
            }
            .rotation3DEffect(
                .degrees(card.isFaceUp ? 180 : 0),
                axis: (x: 0, y: 1, z: 0)
            )
            .rotationEffect(rotationAngle)
            .offset(dragAmount)
            .opacity(card.isMatched ? 0.5 : 1.0)
            .shadow(radius: 4)
            .animation(.easeInOut(duration: 0.4), value: card.isFaceUp)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: dragAmount)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        dragAmount = value.translation
                    }
                    .onEnded { _ in
                        withAnimation(.spring()) {
                            dragAmount = .zero
                        }
                    }
            )
            .simultaneousGesture(
                RotationGesture()
                    .onChanged { angle in
                        rotationAngle = angle
                    }
                    .onEnded { _ in
                        withAnimation(.spring()) {
                            rotationAngle = .zero
                        }
                    }
            )
            .onTapGesture(count: 2) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    viewModel.selectCard(card)
                }
            }
        }
        .aspectRatio(2/3, contentMode: .fit)
    }

    private var CardFront: some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(Color.white)
            .overlay(
                Text(card.content)
                    .font(.system(size: 40))
            )
            .shadow(radius: 3)
            .opacity(card.isFaceUp ? 1 : 0)
    }

    private var CardBack: some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(Color.blue)
            .overlay(
                CardBackPattern
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            )
            .shadow(radius: 3)
            .opacity(card.isFaceUp ? 0 : 1)
    }

    private var CardBackPattern: some View {
        GeometryReader { geometry in
            Path { path in
                let width = geometry.size.width
                let height = geometry.size.height
                let spacing: CGFloat = 12

                var x: CGFloat = -height
                while x < width {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x + height, y: height))
                    x += spacing
                }
            }
            .stroke(Color.white.opacity(0.35), lineWidth: 2)
        }
    }
}
