import Foundation

enum CharacterType: String, CaseIterable {
    case rabbit   // 小兔子白白 - Addition
    case bear     // 小熊笨笨 - Subtraction
    case cat      // 小猫花花 - Carry/Borrow

    var name: String {
        switch self {
        case .rabbit: return "白白"
        case .bear: return "笨笨"
        case .cat: return "花花"
        }
    }

    var role: String {
        switch self {
        case .rabbit: return "加法老师"
        case .bear: return "减法老师"
        case .cat: return "进退位老师"
        }
    }

    var color: String {
        switch self {
        case .rabbit: return "pink"
        case .bear: return "brown"
        case .cat: return "purple"
        }
    }
}

struct Character {
    let type: CharacterType

    var name: String { type.name }
    var role: String { type.role }
    var colorName: String { type.color }

    static let rabbit = Character(type: .rabbit)
    static let bear = Character(type: .bear)
    static let cat = Character(type: .cat)

    static func character(for level: DifficultyLevel) -> Character {
        switch level {
        case .l1, .l2, .l3, .l4:
            return .rabbit
        case .l5, .l6:
            return .cat
        case .l7, .l8:
            return .bear
        }
    }
}