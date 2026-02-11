import SwiftUI

struct CaseResultView: View {
    @EnvironmentObject var game: GameState
    @State private var showContent = false

    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                resultIcon
                    .font(.system(size: 80))
                    .scaleEffect(showContent ? 1.0 : 0.3)

                Text(titleText)
                    .font(.system(size: 28, weight: .black, design: .monospaced))
                    .foregroundColor(titleColor)
                    .multilineTextAlignment(.center)

                Text(descriptionText)
                    .font(.system(size: 15, design: .monospaced))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)

                if let currentCase = game.currentCase {
                    VStack(spacing: 8) {
                        Text("Case #\(currentCase.caseNumber)")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(.gray)
                        Text("Stolen: \(currentCase.stolenItem.name)")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(.gray)
                        Text("Suspect: \(currentCase.thief.name)")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(.gray)
                    }
                }

                Spacer()

                // Rank display
                VStack(spacing: 4) {
                    Text("RANK: \(game.rank.rawValue.uppercased())")
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(.yellow)
                    Text("Cases Won: \(game.casesWon) / \(game.casesCompleted)")
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundColor(.gray)
                }

                // Buttons
                VStack(spacing: 12) {
                    if game.caseOutcome == .captured && game.casesCompleted < 12 {
                        Button(action: { game.startNextCase() }) {
                            HStack {
                                Image(systemName: "arrow.right.circle.fill")
                                Text("NEXT CASE")
                            }
                            .font(.system(size: 16, weight: .bold, design: .monospaced))
                            .foregroundColor(.black)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.green)
                            )
                        }
                        .padding(.horizontal, 40)
                    }

                    if game.casesCompleted >= 12 && game.caseOutcome == .captured {
                        Button(action: { game.showCareerSummary() }) {
                            HStack {
                                Image(systemName: "crown.fill")
                                Text("VIEW CAREER SUMMARY")
                            }
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(.black)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.yellow)
                            )
                        }
                        .padding(.horizontal, 40)
                    }

                    Button(action: { game.returnToMenu() }) {
                        Text("MAIN MENU")
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(.cyan)
                            .padding(.vertical, 10)
                    }
                }

                Spacer()
                    .frame(height: 30)
            }
            .opacity(showContent ? 1 : 0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                showContent = true
            }
        }
    }

    var backgroundColor: Color {
        switch game.caseOutcome {
        case .captured: return Color(red: 0.0, green: 0.1, blue: 0.0)
        case .wrongSuspect: return Color(red: 0.15, green: 0.05, blue: 0.0)
        case .outOfFuel: return Color(red: 0.1, green: 0.0, blue: 0.0)
        case .noWarrant: return Color(red: 0.1, green: 0.05, blue: 0.0)
        case .none: return .black
        }
    }

    var resultIcon: some View {
        Group {
            switch game.caseOutcome {
            case .captured:
                Image(systemName: "checkmark.shield.fill")
                    .foregroundColor(.green)
            case .wrongSuspect:
                Image(systemName: "xmark.octagon.fill")
                    .foregroundColor(.orange)
            case .outOfFuel:
                Image(systemName: "fuelpump.slash.fill")
                    .foregroundColor(.red)
            case .noWarrant:
                Image(systemName: "doc.text.fill")
                    .foregroundColor(.orange)
            case .none:
                Image(systemName: "questionmark.circle")
                    .foregroundColor(.gray)
            }
        }
    }

    var titleText: String {
        switch game.caseOutcome {
        case .captured: return "SUSPECT\nCAPTURED!"
        case .wrongSuspect: return "WRONG\nSUSPECT!"
        case .outOfFuel: return "OUT OF\nFUEL!"
        case .noWarrant: return "NO VALID\nWARRANT!"
        case .none: return ""
        }
    }

    var titleColor: Color {
        switch game.caseOutcome {
        case .captured: return .green
        case .wrongSuspect: return .orange
        case .outOfFuel: return .red
        case .noWarrant: return .orange
        case .none: return .white
        }
    }

    var descriptionText: String {
        guard let currentCase = game.currentCase else { return "" }
        switch game.caseOutcome {
        case .captured:
            if currentCase.thief.id == "carmen" {
                return "Incredible work, \(game.playerName)! You've captured Carmen Sandiego herself! ACME's finest hour!"
            }
            return "Great work, \(game.playerName)! \(currentCase.thief.name) has been apprehended and \(currentCase.stolenItem.name) has been recovered!"
        case .wrongSuspect:
            return "The jury found the suspect innocent. \(currentCase.thief.name) was the real culprit! The \(currentCase.stolenItem.name) remains missing."
        case .outOfFuel:
            return "You ran out of fuel and the trail has gone cold. \(currentCase.thief.name) escaped with \(currentCase.stolenItem.name)!"
        case .noWarrant:
            return "You can't make an arrest without a valid warrant! The suspect slipped away."
        case .none:
            return ""
        }
    }
}
