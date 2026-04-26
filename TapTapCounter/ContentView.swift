import SwiftUI
import UIKit

struct ContentView: View {
    @State private var count = 0
    @State private var hue: Double = 0.0
    @State private var scale: CGFloat = 1.0

    var body: some View {
        ZStack {
            
            // Background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hue: hue, saturation: 0.8, brightness: 1.0),
                    Color(hue: hue + 0.2, saturation: 0.8, brightness: 1.0)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .animation(.linear(duration: 3).repeatForever(autoreverses: true), value: hue)
            .onAppear {
                hue = 1.0
            }

            // Animated Count
            Text("\(count)")
                .font(.system(size: 110, weight: .heavy, design: .rounded))
                .foregroundColor(.white)
                .shadow(radius: 10)
                .scaleEffect(scale)

            // Reset
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        count = 0
                    }) {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.title)
                            .padding(12)
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                    }
                }
                Spacer()
            }
            .padding()
        }
        .contentShape(Rectangle())
        .onTapGesture {
            count += 1

            // Animation
            withAnimation(.spring(response: 0.2, dampingFraction: 0.4)) {
                scale = 1.3
            }
            withAnimation(.spring().delay(0.1)) {
                scale = 1.0
            }

            // Haptic feedback
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        }
    }
}
