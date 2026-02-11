import SwiftUI

struct CityView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color(red: 0.05, green: 0.1, blue: 0.15), .black],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Top bar
                CityTopBar()

                // City info header
                if let city = game.playerCity {
                    CityHeader(city: city)
                }

                Divider().background(Color.cyan.opacity(0.3))

                // Investigation area
                ScrollView {
                    VStack(spacing: 16) {
                        if !game.hasInvestigatedLocation {
                            InvestigatePrompt()
                        } else {
                            ClueResults()
                        }
                    }
                    .padding()
                }

                Divider().background(Color.cyan.opacity(0.3))

                // Action buttons
                ActionBar()
            }
        }
    }
}

struct CityTopBar: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        HStack {
            // Fuel gauge
            HStack(spacing: 6) {
                Image(systemName: "fuelpump.fill")
                    .foregroundColor(fuelColor)
                Text("\(game.fuel)")
                    .font(.system(size: 18, weight: .bold, design: .monospaced))
                    .foregroundColor(fuelColor)
                Text("FUEL")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.gray)
            }

            Spacer()

            // Case number
            if let c = game.currentCase {
                Text("CASE #\(c.caseNumber)")
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(.yellow)
            }

            Spacer()

            // Warrant status
            HStack(spacing: 4) {
                Image(systemName: game.warrantIssuedForSuspect != nil ? "checkmark.seal.fill" : "doc.text")
                    .foregroundColor(game.warrantIssuedForSuspect != nil ? .green : .gray)
                Text("WARRANT")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.5))
    }

    var fuelColor: Color {
        if game.fuel > 15 { return .green }
        if game.fuel > 8 { return .yellow }
        return .red
    }
}

struct CityHeader: View {
    let city: City

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "mappin.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.red)
                VStack(alignment: .leading, spacing: 2) {
                    Text(city.name.uppercased())
                        .font(.system(size: 24, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    Text(city.country)
                        .font(.system(size: 14, weight: .medium, design: .monospaced))
                        .foregroundColor(.cyan)
                }
                Spacer()
                // Continent badge
                Text(city.continent)
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.black)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule().fill(Color.cyan)
                    )
            }

            // Landmark
            HStack {
                Image(systemName: "building.columns.fill")
                    .foregroundColor(.yellow.opacity(0.7))
                Text(city.landmark)
                    .font(.system(size: 13, design: .monospaced))
                    .foregroundColor(.yellow.opacity(0.8))
                Spacer()
            }

            Text(city.description)
                .font(.system(size: 12, design: .monospaced))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color.white.opacity(0.03))
    }
}

struct InvestigatePrompt: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 50))
                .foregroundColor(.cyan.opacity(0.5))

            Text("You've arrived at \(game.playerCity?.name ?? "the city").")
                .font(.system(size: 14, design: .monospaced))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)

            Text("Interview witnesses and look for clues about the V.I.L.E. agent.")
                .font(.system(size: 13, design: .monospaced))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    game.investigate()
                }
            }) {
                HStack {
                    Image(systemName: "person.fill.questionmark")
                    Text("INVESTIGATE")
                }
                .font(.system(size: 16, weight: .bold, design: .monospaced))
                .foregroundColor(.black)
                .padding(.horizontal, 32)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.cyan)
                )
            }
        }
        .padding(.vertical, 30)
    }
}

struct ClueResults: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Check if thief is here
            if game.isThiefHere {
                ThiefPresentBanner()
            }

            Text("WITNESS REPORTS")
                .font(.system(size: 14, weight: .bold, design: .monospaced))
                .foregroundColor(.cyan)

            ForEach(game.currentLocationClues) { clue in
                ClueCard(clue: clue)
            }

            // Evidence summary
            if game.warrantInfo.clueCount > 0 {
                EvidenceSummary()
            }
        }
    }
}

struct ThiefPresentBanner: View {
    var body: some View {
        HStack {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.black)
            Text("THE SUSPECT IS HERE!")
                .font(.system(size: 14, weight: .black, design: .monospaced))
                .foregroundColor(.black)
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.red)
        )
    }
}

struct ClueCard: View {
    let clue: Clue

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: clueIcon)
                .font(.system(size: 16))
                .foregroundColor(clueColor)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 4) {
                Text(witnessLabel)
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(clueColor.opacity(0.7))
                Text(clue.flavorText)
                    .font(.system(size: 14, design: .monospaced))
                    .foregroundColor(.white)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(clueColor.opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(clueColor.opacity(0.2), lineWidth: 1)
                )
        )
    }

    var clueIcon: String {
        switch clue.type {
        case .destinationHint: return "airplane"
        case .gender: return "person.fill"
        case .hairColor: return "comb.fill"
        case .accessory: return "sparkles"
        case .hobby: return "figure.run"
        case .feature: return "ruler"
        }
    }

    var clueColor: Color {
        switch clue.type {
        case .destinationHint: return .cyan
        case .gender, .hairColor, .accessory, .hobby, .feature: return .orange
        }
    }

    var witnessLabel: String {
        let witnesses = ["LOCAL SHOPKEEPER", "TAXI DRIVER", "HOTEL CLERK",
                         "STREET VENDOR", "TOUR GUIDE", "AIRPORT WORKER",
                         "MUSEUM GUARD", "CAFE OWNER"]
        // Use clue id hash to pick a consistent witness name
        let index = abs(clue.id.hashValue) % witnesses.count
        return witnesses[index]
    }
}

struct EvidenceSummary: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("EVIDENCE COLLECTED")
                .font(.system(size: 12, weight: .bold, design: .monospaced))
                .foregroundColor(.orange)

            let info = game.warrantInfo
            if let g = info.knownGender {
                EvidenceRow(label: "Gender", value: g.rawValue)
            }
            if let h = info.knownHairColor {
                EvidenceRow(label: "Hair", value: h.rawValue)
            }
            if let a = info.knownAccessory {
                EvidenceRow(label: "Accessory", value: a.rawValue)
            }
            if let ho = info.knownHobby {
                EvidenceRow(label: "Hobby", value: ho.rawValue)
            }
            if let f = info.knownFeature {
                EvidenceRow(label: "Build", value: f.rawValue)
            }

            Text("\(info.clueCount)/3 clues needed for warrant")
                .font(.system(size: 11, design: .monospaced))
                .foregroundColor(info.canIssueWarrant ? .green : .yellow)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.orange.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.orange.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct EvidenceRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label + ":")
                .font(.system(size: 12, weight: .bold, design: .monospaced))
                .foregroundColor(.gray)
            Text(value)
                .font(.system(size: 12, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
        }
    }
}

struct ActionBar: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        HStack(spacing: 12) {
            // Travel button
            Button(action: { game.currentScreen = .travelMap }) {
                ActionButton(icon: "airplane", label: "TRAVEL", color: .cyan)
            }

            // Warrant button
            Button(action: { game.currentScreen = .warrant }) {
                ActionButton(
                    icon: "doc.text.fill",
                    label: "WARRANT",
                    color: game.warrantInfo.canIssueWarrant ? .yellow : .gray
                )
            }

            // Arrest button (only if thief is here and warrant issued)
            if game.isThiefHere && game.warrantIssuedForSuspect != nil {
                Button(action: { game.attemptArrest() }) {
                    ActionButton(icon: "lock.fill", label: "ARREST", color: .red)
                }
            }
        }
        .padding()
        .background(Color.black.opacity(0.8))
    }
}

struct ActionButton: View {
    let icon: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
            Text(label)
                .font(.system(size: 10, weight: .bold, design: .monospaced))
        }
        .foregroundColor(color)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .stroke(color.opacity(0.4), lineWidth: 1)
        )
    }
}
