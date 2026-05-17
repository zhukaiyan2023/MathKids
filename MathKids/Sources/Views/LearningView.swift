import SwiftUI

struct LearningView: View {
    @ObservedObject var viewModel: LearningViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Color.pink.opacity(0.2), Color.purple.opacity(0.2)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                // Top bar with back button and level
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "house.fill")
                            .font(.title2)
                            .foregroundColor(.pink)
                    }

                    Spacer()

                    Text(viewModel.progress.currentLevel.displayName)
                        .font(.headline)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.5))
                        .cornerRadius(12)

                    Spacer()

                    // Placeholder for symmetry
                    Image(systemName: "house.fill")
                        .font(.title2)
                        .opacity(0)
                }
                .padding(.horizontal)

                Spacer()

                // Character
                CharacterView(character: viewModel.character, size: 120)

                // Mode indicator
                if viewModel.learningMode == .modeA {
                    Text("观看学习模式")
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.orange)
                        .cornerRadius(8)
                }

                // Question
                if let question = viewModel.currentQuestion {
                    QuestionView(question: question)
                }

                Spacer()

                // Answer buttons
                if let question = viewModel.currentQuestion {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(question.options, id: \.self) { option in
                            AnswerButton(
                                answer: option,
                                isSelected: viewModel.selectedAnswer == option,
                                isCorrect: viewModel.isCorrect,
                                action: {
                                    viewModel.submitAnswer(option)
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 32)
                }

                // Continue button (after answering)
                if viewModel.isCorrect != nil || viewModel.showingCelebration {
                    Button(action: { viewModel.proceedToNext() }) {
                        Text("继续")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 160, height: 56)
                            .background(Color.pink)
                            .cornerRadius(28)
                    }
                    .padding(.bottom, 20)
                }

                // Explanation button for mode A
                if viewModel.learningMode == .modeA && viewModel.isCorrect == nil {
                    Button(action: { viewModel.showExplanation() }) {
                        Text("看不懂？点击学习")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.orange.opacity(0.8))
                            .cornerRadius(20)
                    }
                    .padding(.bottom, 20)
                }
            }

            // Celebration overlay
            if viewModel.showingCelebration {
                CelebrationView()
                    .allowsHitTesting(false)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            viewModel.startLearning()
        }
        .sheet(isPresented: $viewModel.showingExplanation) {
            ExplanationView(viewModel: viewModel)
        }
    }
}

#Preview {
    LearningView(viewModel: LearningViewModel())
}