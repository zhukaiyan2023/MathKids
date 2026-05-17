import SwiftUI

struct QuestionView: View {
    let question: Question

    var body: some View {
        VStack(spacing: 24) {
            // Question display
            HStack(spacing: 12) {
                Text("\(question.operand1)")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(.primary)

                Text(question.operation.rawValue)
                    .font(.system(size: 48, weight: .medium))
                    .foregroundColor(.secondary)

                Text("\(question.operand2)")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(.primary)

                Text("=?")
                    .font(.system(size: 48, weight: .medium))
                    .foregroundColor(.secondary)
            }

            // Level indicator
            Text(question.level.displayName)
                .font(.caption)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.pink.opacity(0.2))
                .cornerRadius(12)
        }
    }
}

#Preview {
    QuestionView(question: Question(
        operand1: 8,
        operand2: 7,
        operation: .add,
        answer: 15,
        level: .l5
    ))
    .padding()
}