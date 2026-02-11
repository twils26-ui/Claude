import Foundation

/// Generates contextual clues about the thief's next destination and appearance
struct ClueGenerator {

    // MARK: - Destination Clues

    static func destinationClues(for city: City) -> [String] {
        var clues: [String] = []

        // Language clue
        clues.append("I heard them asking for a phrase book to learn \(city.language).")
        clues.append("They were mumbling something in what sounded like \(city.language).")

        // Currency clue
        clues.append("They were exchanging money for \(city.currency)s at the currency booth.")
        clues.append("I saw them counting a stack of \(city.currency)s.")

        // Flag clue
        let colors = city.flagColors.joined(separator: " and ")
        clues.append("They had a flag with \(colors) on their luggage.")
        clues.append("I noticed a small flag pin — it was \(colors).")

        // Landmark clue
        clues.append("They mentioned wanting to visit the \(city.landmark).")
        clues.append("I overheard them say, 'I can't wait to see the \(city.landmark)!'")

        // Continent clue
        clues.append("They bought a plane ticket to somewhere in \(city.continent).")
        clues.append("They said they were heading to \(city.continent).")

        // Country clue
        clues.append("They asked for directions to the \(city.country) embassy.")

        // Description clue
        clues.append("They were reading a travel guide about a place described as: \(city.description)")

        return clues
    }

    // MARK: - Suspect Appearance Clues

    static func suspectClue(for suspect: Suspect, revealedSoFar: WarrantInfo) -> Clue? {
        var unrevealed: [ClueType] = []

        if revealedSoFar.knownGender == nil {
            unrevealed.append(.gender(suspect.gender))
        }
        if revealedSoFar.knownHairColor == nil {
            unrevealed.append(.hairColor(suspect.hairColor))
        }
        if revealedSoFar.knownAccessory == nil {
            unrevealed.append(.accessory(suspect.accessory))
        }
        if revealedSoFar.knownHobby == nil {
            unrevealed.append(.hobby(suspect.hobby))
        }
        if revealedSoFar.knownFeature == nil {
            unrevealed.append(.feature(suspect.feature))
        }

        guard let chosen = unrevealed.randomElement() else { return nil }

        let text = flavorText(for: chosen, suspect: suspect)
        return Clue(type: chosen, flavorText: text)
    }

    private static func flavorText(for clueType: ClueType, suspect: Suspect) -> String {
        switch clueType {
        case .gender(let g):
            return g == .male
                ? "The person I saw was definitely a man."
                : "The person I saw was definitely a woman."

        case .hairColor(let h):
            let texts = [
                "I noticed they had \(h.rawValue.lowercased()) hair.",
                "The suspect's \(h.rawValue.lowercased()) hair was hard to miss.",
                "\(suspect.pronounPossessive) hair was \(h.rawValue.lowercased()) — I'm sure of it."
            ]
            return texts.randomElement()!

        case .accessory(let a):
            switch a {
            case .earring:
                return "\(suspect.pronounSubject) was wearing a flashy earring."
            case .tattoo:
                return "I spotted a tattoo on \(suspect.pronounObject) arm."
            case .scar:
                return "\(suspect.pronounSubject) had a noticeable scar on \(suspect.pronounPossessive.lowercased()) face."
            case .glasses:
                return "\(suspect.pronounSubject) was wearing thick glasses."
            case .ring:
                return "I noticed a large jeweled ring on \(suspect.pronounPossessive.lowercased()) finger."
            }

        case .hobby(let h):
            switch h {
            case .tennis:
                return "\(suspect.pronounSubject) was carrying a tennis racket."
            case .skiing:
                return "I heard \(suspect.pronounObject) talking about ski slopes."
            case .surfing:
                return "\(suspect.pronounSubject) mentioned catching the perfect wave."
            case .painting:
                return "\(suspect.pronounSubject) had paint stains on \(suspect.pronounPossessive.lowercased()) clothes."
            case .chess:
                return "I saw \(suspect.pronounObject) fiddling with a chess piece."
            case .music:
                return "\(suspect.pronounSubject) was humming a tune and tapping \(suspect.pronounPossessive.lowercased()) foot."
            case .cooking:
                return "\(suspect.pronounSubject) was raving about local recipes."
            case .mountaineering:
                return "\(suspect.pronounSubject) had climbing gear and rope in \(suspect.pronounPossessive.lowercased()) bag."
            }

        case .feature(let f):
            switch f {
            case .tall:
                return "\(suspect.pronounSubject) was really tall — had to duck through the doorway."
            case .short:
                return "\(suspect.pronounSubject) was quite short — could barely see over the counter."
            case .heavy:
                return "\(suspect.pronounSubject) was heavyset — a big, stocky person."
            case .thin:
                return "\(suspect.pronounSubject) was very thin — almost wiry."
            }

        case .destinationHint:
            return ""
        }
    }

    // MARK: - Dead End Clues (wrong city)

    static let deadEndClues: [String] = [
        "I haven't seen anyone suspicious around here.",
        "Nope, nobody matching that description came through.",
        "You might be in the wrong place, detective.",
        "It's been quiet here. No sign of any crooks.",
        "Sorry, I can't help you. Try another city.",
        "The only thing stolen around here was my lunch from the break room.",
        "Wrong trail, gumshoe. Better backtrack."
    ]

    // MARK: - Generate a full set of clues for a location

    static func generateLocationClues(
        nextCity: City?,
        suspect: Suspect,
        warrantInfo: WarrantInfo,
        isCorrectLocation: Bool,
        difficulty: Int
    ) -> [Clue] {
        guard isCorrectLocation, let next = nextCity else {
            // Dead end — give 1-2 dead end messages
            let count = Int.random(in: 1...2)
            return (0..<count).map { _ in
                Clue(type: .destinationHint(""), flavorText: deadEndClues.randomElement()!)
            }
        }

        var clues: [Clue] = []
        let possibleDestClues = destinationClues(for: next).shuffled()

        // Always give at least 1 destination clue, up to 2 based on difficulty
        let destClueCount = difficulty <= 4 ? 2 : 1
        for i in 0..<min(destClueCount, possibleDestClues.count) {
            clues.append(Clue(type: .destinationHint(possibleDestClues[i]),
                              flavorText: possibleDestClues[i]))
        }

        // Give 1-2 suspect appearance clues
        let appearClueCount = difficulty <= 6 ? 2 : 1
        var tempWarrant = warrantInfo
        for _ in 0..<appearClueCount {
            if let clue = suspectClue(for: suspect, revealedSoFar: tempWarrant) {
                clues.append(clue)
                // Update temp warrant so we don't give duplicate clue types
                switch clue.type {
                case .gender(let g): tempWarrant.knownGender = g
                case .hairColor(let h): tempWarrant.knownHairColor = h
                case .accessory(let a): tempWarrant.knownAccessory = a
                case .hobby(let h): tempWarrant.knownHobby = h
                case .feature(let f): tempWarrant.knownFeature = f
                default: break
                }
            }
        }

        return clues.shuffled()
    }
}
