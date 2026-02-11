import SwiftUI

struct ArrestView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {
                if let suspect = game.warrantIssuedForSuspect {
                    Text("ATTEMPTING ARREST")
                        .font(.system(size: 20, weight: .black, design: .monospaced))
                        .foregroundColor(.red)

                    Image(systemName: "lock.shield.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.red)

                    Text("Arresting \(suspect.name)...")
                        .font(.system(size: 16, design: .monospaced))
                        .foregroundColor(.white)

                    Button("MAKE ARREST") {
                        game.attemptArrest()
                    }
                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                    .foregroundColor(.black)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.red)
                    )
                } else {
                    Text("No warrant issued!")
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundColor(.red)

                    Button("Go Back") {
                        game.currentScreen = .city
                    }
                    .font(.system(size: 14, design: .monospaced))
                    .foregroundColor(.cyan)
                }
            }
        }
    }
}
