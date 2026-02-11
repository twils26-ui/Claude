import SwiftUI

struct GameOverView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Image(systemName: "flag.checkered")
                    .font(.system(size: 60))
                    .foregroundColor(.yellow)

                Text("GAME OVER")
                    .font(.system(size: 32, weight: .black, design: .monospaced))
                    .foregroundColor(.yellow)

                Text("Cases Completed: \(game.casesCompleted)")
                    .font(.system(size: 16, design: .monospaced))
                    .foregroundColor(.white)

                Text("Cases Won: \(game.casesWon)")
                    .font(.system(size: 16, design: .monospaced))
                    .foregroundColor(.green)

                Text("Final Rank: \(game.rank.rawValue)")
                    .font(.system(size: 18, weight: .bold, design: .monospaced))
                    .foregroundColor(.yellow)

                Button(action: { game.returnToMenu() }) {
                    Text("RETURN TO MAIN MENU")
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.yellow)
                        )
                }
                .padding(.top, 20)
            }
        }
    }
}
