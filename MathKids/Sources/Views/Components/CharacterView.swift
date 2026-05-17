import SwiftUI

struct CharacterView: View {
    let character: Character
    let size: CGFloat

    @State private var isAnimating = false

    var body: some View {
        ZStack {
            // Character background circle
            Circle()
                .fill(characterColor.opacity(0.3))
                .frame(width: size, height: size)

            // Character emoji placeholder (can be replaced with actual images)
            Text(characterEmoji)
                .font(.system(size: size * 0.5))
                .scaleEffect(isAnimating ? 1.1 : 1.0)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever()) {
                isAnimating = true
            }
        }
    }

    private var characterColor: Color {
        switch character.type {
        case .rabbit: return .pink
        case .bear: return .brown
        case .cat: return .purple
        }
    }

    private var characterEmoji: String {
        switch character.type {
        case .rabbit: return "🐰"
        case .bear: return "🐻"
        case .cat: return "🐱"
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        CharacterView(character: .rabbit, size: 100)
        CharacterView(character: .bear, size: 100)
        CharacterView(character: .cat, size: 100)
    }
}