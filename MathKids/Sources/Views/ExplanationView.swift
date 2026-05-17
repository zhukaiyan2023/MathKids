import SwiftUI

struct ExplanationView: View {
    @ObservedObject var viewModel: LearningViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                // Soft background
                LinearGradient(
                    colors: [Color.pink.opacity(0.3), Color.purple.opacity(0.3)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Character
                        CharacterView(character: viewModel.character, size: 100)

                        if let question = viewModel.currentQuestion {
                            explanationContent(for: question)
                        }

                        // Got it button
                        Button(action: { dismiss() }) {
                            Text("我明白了！")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 180, height: 56)
                                .background(Color.pink)
                                .cornerRadius(28)
                        }
                        .padding(.top, 20)
                    }
                    .padding()
                }
            }
            .navigationTitle("学习时间")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }

    @ViewBuilder
    private func explanationContent(for question: Question) -> some View {
        switch question.level {
        case .l1, .l2, .l3:
            // Story mode for simple levels
            storyExplanation(for: question)
        case .l4, .l5, .l6:
            // Visual mode for carry operations
            carryVisualExplanation(for: question)
        case .l7, .l8:
            // Borrow mode for subtraction
            borrowVisualExplanation(for: question)
        }
    }

    private func storyExplanation(for question: Question) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(viewModel.character.name + "有话说：")
                .font(.headline)
                .foregroundColor(.secondary)

            if question.operation == .add {
                Text("我有\(question.operand1)个苹果，")
                + Text("再给我\(question.operand2)个好不好？")
            } else {
                Text("我有\(question.operand1)个小伙伴，")
                + Text("走了\(question.operand2)个，还剩几个呀？")
            }
            .font(.title2)
            .foregroundColor(.primary)
            .multilineTextAlignment(.leading)

            // Simple visual with emojis
            HStack(spacing: 8) {
                ForEach(0..<question.operand1, id: \.self) { _ in
                    Text("🍎")
                        .font(.system(size: 32))
                }
                Text(question.operation.rawValue)
                    .font(.title)
                    .foregroundColor(.secondary)
                ForEach(0..<question.operand2, id: \.self) { _ in
                    Text("🍎")
                        .font(.system(size: 32))
                }
                Text("= ?")
                    .font(.title)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.white.opacity(0.5))
            .cornerRadius(16)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
    }

    private func carryVisualExplanation(for question: Question) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("凑十法动画演示")
                .font(.headline)
                .foregroundColor(.secondary)

            Text("\(question.operand1) + \(question.operand2) = ?")
                .font(.title)
                .fontWeight(.bold)

            if question.operation == .add {
                let complement = 10 - question.operand1
                Text("把\(question.operand2)分成\(complement)和\(question.operand2 - complement)")
                    .font(.body)

                HStack(spacing: 16) {
                    // First group of 10
                    VStack {
                        HStack(spacing: 4) {
                            ForEach(0..<min(question.operand1, 10), id: \.self) { _ in
                                Rectangle()
                                    .fill(Color.orange)
                                    .frame(width: 24, height: 24)
                                    .cornerRadius(4)
                            }
                        }
                        Text("\(question.operand1)")
                            .font(.caption)
                    }

                    Text("+")
                        .font(.title)

                    // Complement
                    VStack {
                        HStack(spacing: 4) {
                            ForEach(0..<complement, id: \.self) { _ in
                                Rectangle()
                                    .fill(Color.blue)
                                    .frame(width: 24, height: 24)
                                    .cornerRadius(4)
                            }
                        }
                        Text("+\(complement)")
                            .font(.caption)
                    }

                    Text("= 10")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .padding()
                .background(Color.white.opacity(0.5))
                .cornerRadius(16)

                Text("然后加上剩下的\(question.operand2 - complement)，答案是\(question.answer)！")
                    .font(.body)
                    .foregroundColor(.primary)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
    }

    private func borrowVisualExplanation(for question: Question) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("借十法动画演示")
                .font(.headline)
                .foregroundColor(.secondary)

            Text("\(question.operand1) - \(question.operand2) = ?")
                .font(.title)
                .fontWeight(.bold)

            if question.operation == .subtract {
                let borrow = 10
                let remaining = question.operand1 - borrow
                let actualBorrow = question.operand2 - borrow

                Text("从\(question.operand1)里拿出10，先算\(borrow) - \(question.operand2) = \(borrow - question.operand2)")
                    .font(.body)

                HStack(spacing: 16) {
                    // Original number
                    VStack {
                        Text("\(question.operand1)")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("原始")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Text("→")
                        .font(.title)

                    // After borrowing
                    VStack {
                        HStack(spacing: 4) {
                            Text("\(remaining)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("+10")
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                        Text("借10")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.5))
                .cornerRadius(16)

                Text("然后加上剩下的：\(remaining) + \(borrow - question.operand2) = \(question.answer)")
                    .font(.body)
                    .foregroundColor(.primary)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
    }
}

#Preview {
    let vm = LearningViewModel()
    vm.currentQuestion = Question(operand1: 15, operand2: 8, operation: .subtract, answer: 7, level: .l7)
    return ExplanationView(viewModel: vm)
}