import Foundation

/// Represents a single case/mission for the player to solve
struct Case {
    let caseNumber: Int
    let stolenItem: StolenItem
    let thief: Suspect
    let trail: [City]         // Sequence of cities the thief visited
    let startCity: City       // Where the crime was committed

    /// Maximum fuel for this case (decreases with difficulty)
    var maxFuel: Int {
        switch caseNumber {
        case 1...3: return 30
        case 4...6: return 25
        case 7...9: return 20
        case 10...11: return 18
        default: return 15     // Case 12 (Carmen)
        }
    }

    /// Number of trail stops (increases with difficulty)
    var trailLength: Int {
        trail.count
    }
}

/// Clue types the player can discover
enum ClueType: Codable, Hashable {
    case destinationHint(String)   // Hint about next city
    case hairColor(HairColor)
    case gender(Gender)
    case accessory(Accessory)
    case hobby(Hobby)
    case feature(Feature)
}

struct Clue: Identifiable, Hashable {
    let id = UUID()
    let type: ClueType
    let flavorText: String         // The witness dialogue that reveals the clue
}

/// Tracks the state of warrant evidence
struct WarrantInfo {
    var knownGender: Gender?
    var knownHairColor: HairColor?
    var knownAccessory: Accessory?
    var knownHobby: Hobby?
    var knownFeature: Feature?

    var clueCount: Int {
        [knownGender != nil, knownHairColor != nil, knownAccessory != nil,
         knownHobby != nil, knownFeature != nil].filter { $0 }.count
    }

    var canIssueWarrant: Bool {
        clueCount >= 3
    }

    /// Returns matching suspects from the full list
    func matchingSuspects(from suspects: [Suspect]) -> [Suspect] {
        suspects.filter { suspect in
            if let g = knownGender, suspect.gender != g { return false }
            if let h = knownHairColor, suspect.hairColor != h { return false }
            if let a = knownAccessory, suspect.accessory != a { return false }
            if let ho = knownHobby, suspect.hobby != ho { return false }
            if let f = knownFeature, suspect.feature != f { return false }
            return true
        }
    }
}

enum DetectiveRank: String, CaseIterable {
    case rookie = "Rookie"
    case sleuth = "Sleuth"
    case investigator = "Investigator"
    case spy = "Spy Catcher"
    case detective = "Detective"
    case ace = "Ace Detective"
    case superSleuth = "Super Sleuth"

    static func rank(forCasesCompleted count: Int) -> DetectiveRank {
        switch count {
        case 0...1: return .rookie
        case 2...3: return .sleuth
        case 4...5: return .investigator
        case 6...7: return .spy
        case 8...9: return .detective
        case 10...11: return .ace
        default: return .superSleuth
        }
    }

    var badgeSymbol: String {
        switch self {
        case .rookie: return "shield"
        case .sleuth: return "shield.fill"
        case .investigator: return "star"
        case .spy: return "star.fill"
        case .detective: return "star.circle"
        case .ace: return "star.circle.fill"
        case .superSleuth: return "crown.fill"
        }
    }
}
