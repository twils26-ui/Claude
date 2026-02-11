import SwiftUI

struct BriefingView: View {
    @EnvironmentObject var game: GameState
    @State private var textRevealed = false
    @State private var showButton = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.0, green: 0.1, blue: 0.2), .black],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Chief header
                HStack {
                    Image(systemName: "tv.fill")
                        .font(.system(size: 40))
                        .foregroundColor(.cyan)
                    VStack(alignment: .leading) {
                        Text("INCOMING TRANSMISSION")
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundColor(.cyan)
                        Text("THE CHIEF")
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    RankBadge(rank: game.rank)
                }
                .padding()
                .background(Color.white.opacity(0.05))

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        if let currentCase = game.currentCase {
                            // Case number
                            Text("CASE #\(currentCase.caseNumber)")
                                .font(.system(size: 24, weight: .black, design: .monospaced))
                                .foregroundColor(.yellow)

                            Divider().background(Color.yellow.opacity(0.3))

                            // Briefing text
                            Group {
                                Text("Good day, \(game.playerName).")
                                    .foregroundColor(.green)

                                Text("We have a situation. A V.I.L.E. agent has stolen **\(currentCase.stolenItem.name)** from \(currentCase.stolenItem.origin)!")
                                    .foregroundColor(.white)

                                Text("\"\(currentCase.stolenItem.description)\"")
                                    .italic()
                                    .foregroundColor(.gray)

                                Text("Our sources indicate the thief was last spotted in **\(currentCase.startCity.displayName)**. Travel there immediately and pick up the trail.")
                                    .foregroundColor(.white)

                                Text("You have **\(currentCase.maxFuel) units of fuel**. Use it wisely — once you run out, the case goes cold.")
                                    .foregroundColor(.orange)

                                Text("Interview witnesses, gather clues, and when you have enough evidence, contact Warren the Warrant Robot to issue an arrest warrant.")
                                    .foregroundColor(.white)

                                Text("Good luck, \(game.rank.rawValue) \(game.playerName). ACME is counting on you.")
                                    .foregroundColor(.green)
                                    .fontWeight(.bold)
                            }
                            .font(.system(size: 16, design: .monospaced))
                            .opacity(textRevealed ? 1 : 0)
                        }
                    }
                    .padding(20)
                }

                Spacer()

                if showButton {
                    Button(action: {
                        game.proceedToCity()
                    }) {
                        HStack {
                            Image(systemName: "airplane.departure")
                            Text("HEAD TO \(game.currentCase?.startCity.name.uppercased() ?? "CITY")")
                        }
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.yellow)
                        )
                    }
                    .padding(.bottom, 30)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .onAppear {
            withAnimation(.easeIn(duration: 0.8)) {
                textRevealed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                withAnimation(.spring()) {
                    showButton = true
                }
            }
        }
    }
}

struct RankBadge: View {
    let rank: DetectiveRank

    var body: some View {
        VStack(spacing: 2) {
            Image(systemName: rank.badgeSymbol)
                .font(.system(size: 20))
                .foregroundColor(.yellow)
            Text(rank.rawValue)
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundColor(.yellow)
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.yellow.opacity(0.5), lineWidth: 1)
        )
    }
}
