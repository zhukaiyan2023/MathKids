import Foundation

struct LearningProgress: Codable {
    var currentLevel: DifficultyLevel
    var correctStreak: Int
    var wrongStreak: Int
    var totalQuestionsAnswered: Int
    var correctAnswers: Int

    init() {
        self.currentLevel = .l1
        self.correctStreak = 0
        self.wrongStreak = 0
        self.totalQuestionsAnswered = 0
        self.correctAnswers = 0
    }

    mutating func recordAnswer(isCorrect: Bool) {
        totalQuestionsAnswered += 1
        if isCorrect {
            correctAnswers += 1
            correctStreak += 1
            wrongStreak = 0
        } else {
            wrongStreak += 1
            correctStreak = 0
        }
    }

    var shouldLevelUp: Bool {
        correctStreak >= 3 && currentLevel.next() != nil
    }

    var shouldShowModeA: Bool {
        wrongStreak >= 2
    }

    mutating func levelUp() {
        if let next = currentLevel.next() {
            currentLevel = next
            correctStreak = 0
        }
    }

    mutating func resetStreaks() {
        correctStreak = 0
        wrongStreak = 0
    }

    func save() {
        if let data = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(data, forKey: "learningProgress")
        }
    }

    static func load() -> LearningProgress {
        guard let data = UserDefaults.standard.data(forKey: "learningProgress"),
              let progress = try? JSONDecoder().decode(LearningProgress.self, from: data) else {
            return LearningProgress()
        }
        return progress
    }
}