import Foundation

/// Generates randomized cases with trails of cities
struct CaseGenerator {

    static func generateCase(number: Int, completedSuspects: Set<String>) -> Case {
        let allCities = City.allCities.shuffled()
        let availableSuspects = Suspect.allSuspects.filter {
            $0.id != "carmen" && !completedSuspects.contains($0.id)
        }

        // For the final case, use Carmen
        let thief: Suspect
        if number >= 12 || availableSuspects.isEmpty {
            thief = Suspect.allSuspects.first { $0.id == "carmen" }!
        } else {
            thief = availableSuspects.randomElement()!
        }

        // Trail length scales with difficulty
        let trailLength: Int
        switch number {
        case 1...3: trailLength = 4
        case 4...6: trailLength = 5
        case 7...9: trailLength = 5
        case 10...11: trailLength = 6
        default: trailLength = 6
        }

        // Pick a start city and build a trail
        let startCity = allCities[0]
        var trail: [City] = []
        var usedCities: Set<String> = [startCity.id]

        for _ in 0..<trailLength {
            if let next = allCities.first(where: { !usedCities.contains($0.id) }) {
                trail.append(next)
                usedCities.insert(next.id)
            }
        }

        // Pick a stolen item
        let item = StolenItem.allItems.randomElement()!

        return Case(
            caseNumber: number,
            stolenItem: item,
            thief: thief,
            trail: trail,
            startCity: startCity
        )
    }
}
