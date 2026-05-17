import SwiftUI

struct AnswerButton: View {
    let answer: Int
    let isSelected: Bool
    let isCorrect: Bool?
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text("\(answer)")
                .font(.system(size: 48, weight: .bold))
                .foregroundColor(textColor)
                .frame(minWidth: 120, minHeight: 80)
                .background(backgroundColor)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isCorrect != nil)
        .onLongPressGesture(minimumDuration: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }

    private var backgroundColor: Color {
        if let correct = isCorrect {
            return correct ? Color.green.opacity(0.3) : Color.red.opacity(0.3)
        }
        if isSelected {
            return Color.pink.opacity(0.4)
        }
        return Color.white
    }

    private var textColor: Color {
        if isCorrect != nil {
            return .primary
        }
        return .primary
    }
}

#Preview {
    VStack(spacing: 20) {
        AnswerButton(answer: 15, isSelected: false, isCorrect: nil, action: {})
        AnswerButton(answer: 15, isSelected: true, isCorrect: nil, action: {})
        AnswerButton(answer: 15, isSelected: false, isCorrect: true, action: {})
        AnswerButton(answer: 15, isSelected: false, isCorrect: false, action: {})
    }
}