import SwiftUI

enum LearningMode {
    case modeB  // Default: progressive Q&A
    case modeA  // Triggered after 2 wrong: watch animation → practice → answer
}

@MainActor
class LearningViewModel: ObservableObject {
    @Published var progress: LearningProgress
    @Published var currentQuestion: Question?
    @Published var learningMode: LearningMode = .modeB
    @Published var showingExplanation: Bool = false
    @Published var showingCelebration: Bool = false
    @Published var selectedAnswer: Int?
    @Published var isCorrect: Bool?

    var character: Character {
        Character(type: progress.currentLevel.character)
    }

    init() {
        self.progress = LearningProgress.load()
    }

    func startLearning() {
        generateNewQuestion()
    }

    func generateNewQuestion() {
        currentQuestion = QuestionGenerator.generate(for: progress.currentLevel)
        selectedAnswer = nil
        isCorrect = nil

        // Check if we should switch modes
        if progress.shouldShowModeA && learningMode == .modeB {
            learningMode = .modeA
        }
    }

    func submitAnswer(_ answer: Int) {
        guard let question = currentQuestion else { return }

        selectedAnswer = answer
        isCorrect = (answer == question.answer)

        guard let correct = isCorrect else { return }
        progress.recordAnswer(isCorrect: correct)

        if correct {
            showingCelebration = true
            if progress.shouldLevelUp {
                progress.levelUp()
            }
        }

        progress.save()
    }

    func proceedToNext() {
        showingCelebration = false
        showingExplanation = false

        if learningMode == .modeA && isCorrect == true {
            learningMode = .modeB
            progress.resetStreaks()
        }

        generateNewQuestion()
    }

    func showExplanation() {
        showingExplanation = true
    }

    func hideExplanation() {
        showingExplanation = false
    }

    func resetProgress() {
        progress = LearningProgress()
        progress.save()
        learningMode = .modeB
        generateNewQuestion()
    }
}