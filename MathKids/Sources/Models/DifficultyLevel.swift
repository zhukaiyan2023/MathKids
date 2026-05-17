import Foundation

enum DifficultyLevel: Int, CaseIterable, Codable {
    case l1 = 1  // 10以内加法
    case l2 = 2  // 10以内减法
    case l3 = 3  // 10以内混合
    case l4 = 4  // 20以内加法（不进位）
    case l5 = 5  // 20以内加法（凑十法）
    case l6 = 6  // 20以内减法（不退位）
    case l7 = 7  // 20以内减法（借十法）
    case l8 = 8  // 混合练习

    var displayName: String {
        switch self {
        case .l1: return "初级加法"
        case .l2: return "初级减法"
        case .l3: return "初级混合"
        case .l4: return "中级加法"
        case .l5: return "凑十法"
        case .l6: return "中级减法"
        case .l7: return "借十法"
        case .l8: return "综合练习"
        }
    }

    var character: CharacterType {
        switch self {
        case .l1, .l2, .l3, .l4: return .rabbit
        case .l5, .l6: return .cat
        case .l7, .l8: return .bear
        }
    }

    var needsVisual: Bool {
        switch self {
        case .l1, .l2, .l3: return false  // Simple, can use story mode
        case .l4, .l5, .l6, .l7, .l8: return true  // Needs animation
        }
    }

    func next() -> DifficultyLevel? {
        guard self.rawValue < 8 else { return nil }
        return DifficultyLevel(rawValue: self.rawValue + 1)
    }

    static func from(streak: Int, currentLevel: DifficultyLevel) -> DifficultyLevel {
        if streak >= 3 {
            return currentLevel.next() ?? currentLevel
        }
        return currentLevel
    }
}