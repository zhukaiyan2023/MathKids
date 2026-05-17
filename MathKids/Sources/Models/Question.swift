import Foundation

struct Question: Identifiable {
    let id = UUID()
    let operand1: Int
    let operand2: Int
    let operation: Operation
    let answer: Int
    let level: DifficultyLevel

    enum Operation: String {
        case add = "+"
        case subtract = "-"
    }

    var displayString: String {
        "\(operand1) \(operation.rawValue) \(operand2) = ?"
    }

    var options: [Int] {
        let correct = answer
        var wrongAnswers = generateWrongAnswers(correct: correct, count: 3)
        var allOptions = wrongAnswers + [correct]
        allOptions.shuffle()
        return allOptions
    }

    private func generateWrongAnswers(correct: Int, count: Int) -> [Int] {
        var wrongs: Set<Int> = []
        let range = max(1, correct - 5)...(correct + 5)
        while wrongs.count < count {
            let candidate = Int.random(in: range)
            if candidate != correct && candidate >= 0 {
                wrongs.insert(candidate)
            }
        }
        return Array(wrongs)
    }
}

struct QuestionGenerator {
    static func generate(for level: DifficultyLevel) -> Question {
        switch level {
        case .l1:
            return generateAddWithin10()
        case .l2:
            return generateSubtractWithin10()
        case .l3:
            return Bool.random() ? generateAddWithin10() : generateSubtractWithin10()
        case .l4:
            return generateAddWithin20NoCarry()
        case .l5:
            return generateAddWithin20WithCarry()
        case .l6:
            return generateSubtractWithin20NoBorrow()
        case .l7:
            return generateSubtractWithin20WithBorrow()
        case .l8:
            return [generateAddWithin10(), generateSubtractWithin10(),
                    generateAddWithin20WithCarry(), generateSubtractWithin20WithBorrow()].randomElement() ?? generateAddWithin10()
        }
    }

    // L1: 10以内加法, e.g., 3+4, 6+2, 5+3
    private static func generateAddWithin10() -> Question {
        let a = Int.random(in: 1...7)
        let b = Int.random(in: 1...(10-a))
        return Question(operand1: a, operand2: b, operation: .add, answer: a+b, level: .l1)
    }

    // L2: 10以内减法, e.g., 7-3, 9-4
    private static func generateSubtractWithin10() -> Question {
        let b = Int.random(in: 1...7)
        let a = Int.random(in: b...9)
        return Question(operand1: a, operand2: b, operation: .subtract, answer: a-b, level: .l2)
    }

    // L4: 20以内加法（不进位）, e.g., 12+5, 14+3
    private static func generateAddWithin20NoCarry() -> Question {
        let a = Int.random(in: 10...17)
        let b = Int.random(in: 2...(20-a))
        return Question(operand1: a, operand2: b, operation: .add, answer: a+b, level: .l4)
    }

    // L5: 20以内加法（凑十法）, e.g., 8+7, 6+9
    private static func generateAddWithin20WithCarry() -> Question {
        let b = Int.random(in: 5...9)
        let a = Int.random(in: 5...9)
        return Question(operand1: a, operand2: b, operation: .add, answer: a+b, level: .l5)
    }

    // L6: 20以内减法（不退位）, e.g., 18-5, 17-3
    private static func generateSubtractWithin20NoBorrow() -> Question {
        let b = Int.random(in: 2...6)
        let a = Int.random(in: (10+b)...19)
        return Question(operand1: a, operand2: b, operation: .subtract, answer: a-b, level: .l6)
    }

    // L7: 20以内减法（借十法）, e.g., 15-8, 13-6
    private static func generateSubtractWithin20WithBorrow() -> Question {
        let b = Int.random(in: 6...9)
        // Generate a where ones digit < b to guarantee borrowing
        let onesDigit = Int.random(in: 0..<b)  // 0 to b-1, so definitely < b
        let tensDigit = Int.random(in: 1...9)  // 1-9 for tens place
        let a = tensDigit * 10 + onesDigit
        return Question(operand1: a, operand2: b, operation: .subtract, answer: a-b, level: .l7)
    }
}