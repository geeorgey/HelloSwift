//
//  ContentView.swift
//  HelloWorld
//
//  Created by George YOSHIDA on 2026/01/09.
//

import SwiftUI
import Combine

struct ContentView: View {
    @State private var position = CGPoint(x: 150, y: 300)
    @State private var scale: CGFloat = 1.0
    @State private var rotation: Double = 0
    @State private var opacity: Double = 1.0
    @State private var colorIndex: Int = 0
    @State private var fontSize: CGFloat = 40

    let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink, .cyan, .mint]

    let timer = Timer.publish(every: 2.0, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.black.ignoresSafeArea()

                Text("HelloSwift!")
                    .font(.system(size: fontSize, weight: .bold, design: .rounded))
                    .foregroundColor(colors[colorIndex])
                    .shadow(color: colors[colorIndex].opacity(0.8), radius: 10, x: 0, y: 0)
                    .scaleEffect(scale)
                    .rotationEffect(.degrees(rotation))
                    .opacity(opacity)
                    .position(position)
                    .onReceive(timer) { _ in
                        animateText(in: geometry.size)
                    }
            }
        }
        .onAppear {
            startInitialAnimation()
        }
    }

    private func startInitialAnimation() {
        withAnimation(.easeInOut(duration: 1.0)) {
            scale = 1.2
        }
    }

    private func animateText(in size: CGSize) {
        let animation = Int.random(in: 0...5)

        withAnimation(.easeInOut(duration: 1.5)) {
            // ランダムな位置に移動
            let padding: CGFloat = 100
            position = CGPoint(
                x: CGFloat.random(in: padding...(size.width - padding)),
                y: CGFloat.random(in: padding...(size.height - padding))
            )

            // 色を変更
            colorIndex = (colorIndex + 1) % colors.count

            // アニメーションの種類によって異なる効果
            switch animation {
            case 0: // 回転
                rotation += Double.random(in: -360...360)
            case 1: // 拡大縮小
                scale = CGFloat.random(in: 0.5...2.0)
            case 2: // フェード
                opacity = Double.random(in: 0.3...1.0)
            case 3: // フォントサイズ変更
                fontSize = CGFloat.random(in: 30...60)
            case 4: // 複合アニメーション
                rotation += Double.random(in: -180...180)
                scale = CGFloat.random(in: 0.8...1.5)
            default: // リセット
                rotation = 0
                scale = 1.0
                opacity = 1.0
                fontSize = 40
            }
        }
    }
}

#Preview {
    ContentView()
}
