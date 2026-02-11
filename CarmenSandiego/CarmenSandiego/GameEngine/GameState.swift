import SwiftUI

enum GameScreen {
    case mainMenu
    case briefing
    case city
    case travelMap
    case warrant
    case arrest
    case caseResult
    case gameOver
    case careerSummary
}

enum CaseOutcome {
    case captured
    case wrongSuspect
    case outOfFuel
    case noWarrant
}

/// The central game state manager
class GameState: ObservableObject {
    // MARK: - Navigation
    @Published var currentScreen: GameScreen = .mainMenu

    // MARK: - Career
    @Published var playerName: String = "Detective"
    @Published var casesCompleted: Int = 0
    @Published var casesWon: Int = 0
    @Published var completedSuspectIds: Set<String> = []

    var rank: DetectiveRank {
        DetectiveRank.rank(forCasesCompleted: casesWon)
    }

    // MARK: - Current Case
    @Published var currentCase: Case?
    @Published var currentCityIndex: Int = 0  // Index along the trail where the thief currently is
    @Published var playerCity: City?
    @Published var fuel: Int = 30
    @Published var warrantInfo: WarrantInfo = WarrantInfo()
    @Published var warrantIssuedForSuspect: Suspect?
    @Published var discoveredClues: [Clue] = []
    @Published var visitedCities: Set<String> = []
    @Published var caseOutcome: CaseOutcome?

    // MARK: - Location Clues
    @Published var currentLocationClues: [Clue] = []
    @Published var hasInvestigatedLocation: Bool = false

    // Thief presence: the thief is at trail[currentCityIndex]
    // Once the player visits that city, the thief moves to the next stop
    var thiefCity: City? {
        guard let c = currentCase else { return nil }
        if currentCityIndex < c.trail.count {
            return c.trail[currentCityIndex]
        }
        // Thief is at the last city on the trail
        return c.trail.last
    }

    var isThiefHere: Bool {
        guard let tc = thiefCity, let pc = playerCity else { return false }
        return tc.id == pc.id && currentCityIndex >= (currentCase?.trail.count ?? 0)
    }

    var isOnTrail: Bool {
        guard let pc = playerCity, let c = currentCase else { return false }
        // Player is on the trail if they're at a city in the trail at or before the thief
        return c.trail.contains(where: { $0.id == pc.id })
    }

    /// The next city the thief is heading toward (for clue generation)
    var nextCityOnTrail: City? {
        guard let c = currentCase else { return nil }
        // If player is at a city that matches trail[i], the next clue points to trail[i+1]
        guard let pc = playerCity else { return nil }
        for (i, city) in c.trail.enumerated() {
            if city.id == pc.id && i + 1 < c.trail.count {
                return c.trail[i + 1]
            }
        }
        return nil
    }

    /// Cities available to travel to from current location
    var availableDestinations: [City] {
        guard let pc = playerCity else { return [] }
        return City.allCities
            .filter { $0.id != pc.id }
            .sorted { pc.fuelCost(to: $0) < pc.fuelCost(to: $1) }
    }

    // MARK: - Actions

    func startNewGame(name: String) {
        playerName = name
        casesCompleted = 0
        casesWon = 0
        completedSuspectIds = []
        startNextCase()
    }

    func startNextCase() {
        let caseNum = casesCompleted + 1
        let newCase = CaseGenerator.generateCase(number: caseNum, completedSuspects: completedSuspectIds)
        currentCase = newCase
        playerCity = newCase.startCity
        fuel = newCase.maxFuel
        currentCityIndex = 0
        warrantInfo = WarrantInfo()
        warrantIssuedForSuspect = nil
        discoveredClues = []
        visitedCities = [newCase.startCity.id]
        currentLocationClues = []
        hasInvestigatedLocation = false
        caseOutcome = nil
        currentScreen = .briefing
    }

    func proceedToCity() {
        currentScreen = .city
        hasInvestigatedLocation = false
        currentLocationClues = []
    }

    func investigate() {
        guard let c = currentCase, let pc = playerCity else { return }
        hasInvestigatedLocation = true

        // Check if player is on the correct trail
        let onTrail = c.trail.contains(where: { $0.id == pc.id })

        // Check if thief is at this location (final stop)
        if isThiefHere {
            // The thief is here! Clues should reflect that
            currentLocationClues = [
                Clue(type: .destinationHint(""),
                     flavorText: "Wait... I think the suspect is still here! Look around!"),
                Clue(type: .destinationHint(""),
                     flavorText: "Someone matching the description was just seen nearby!")
            ]
            return
        }

        // Find where we are in the trail
        if onTrail {
            let trailIndex = c.trail.firstIndex(where: { $0.id == pc.id })!

            // Advance the thief if the player reaches or passes their position
            if trailIndex >= currentCityIndex {
                currentCityIndex = min(trailIndex + 1, c.trail.count)
            }

            // Next city for clue generation
            let nextCity: City?
            if trailIndex + 1 < c.trail.count {
                nextCity = c.trail[trailIndex + 1]
            } else {
                // Player is at the last trail city — thief is here
                nextCity = nil
            }

            let clues = ClueGenerator.generateLocationClues(
                nextCity: nextCity,
                suspect: c.thief,
                warrantInfo: warrantInfo,
                isCorrectLocation: true,
                difficulty: c.caseNumber
            )
            currentLocationClues = clues

            // Update warrant info from appearance clues
            for clue in clues {
                updateWarrantInfo(from: clue.type)
            }
            discoveredClues.append(contentsOf: clues)
        } else {
            // Wrong city — dead end
            let clues = ClueGenerator.generateLocationClues(
                nextCity: nil,
                suspect: c.thief,
                warrantInfo: warrantInfo,
                isCorrectLocation: false,
                difficulty: c.caseNumber
            )
            currentLocationClues = clues
        }
    }

    private func updateWarrantInfo(from clueType: ClueType) {
        switch clueType {
        case .gender(let g): warrantInfo.knownGender = g
        case .hairColor(let h): warrantInfo.knownHairColor = h
        case .accessory(let a): warrantInfo.knownAccessory = a
        case .hobby(let h): warrantInfo.knownHobby = h
        case .feature(let f): warrantInfo.knownFeature = f
        case .destinationHint: break
        }
    }

    func travelTo(city: City) {
        guard let pc = playerCity else { return }
        let cost = pc.fuelCost(to: city)
        fuel -= cost

        if fuel <= 0 {
            fuel = 0
            caseOutcome = .outOfFuel
            currentScreen = .caseResult
            return
        }

        playerCity = city
        visitedCities.insert(city.id)
        hasInvestigatedLocation = false
        currentLocationClues = []
        currentScreen = .city
    }

    func issueWarrant(for suspect: Suspect) {
        warrantIssuedForSuspect = suspect
    }

    func attemptArrest() {
        guard let c = currentCase else { return }

        // Must have a warrant
        guard let warrantSuspect = warrantIssuedForSuspect else {
            caseOutcome = .noWarrant
            currentScreen = .caseResult
            return
        }

        // Must be at the thief's location (last trail city or caught up)
        if isThiefHere || (playerCity?.id == thiefCity?.id) {
            if warrantSuspect.id == c.thief.id {
                caseOutcome = .captured
                casesWon += 1
                completedSuspectIds.insert(c.thief.id)
            } else {
                caseOutcome = .wrongSuspect
            }
        } else {
            // Thief not here
            caseOutcome = .noWarrant
        }

        casesCompleted += 1
        currentScreen = .caseResult
    }

    func returnToMenu() {
        currentScreen = .mainMenu
    }

    func showCareerSummary() {
        currentScreen = .careerSummary
    }
}
