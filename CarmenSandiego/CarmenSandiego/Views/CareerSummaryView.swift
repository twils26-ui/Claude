import SwiftUI

struct CareerSummaryView: View {
    @EnvironmentObject var game: GameState
    @State private var animateIn = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.15, green: 0.1, blue: 0.0), .black],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            // Celebration particles
            if animateIn {
                CelebrationParticles()
            }

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "crown.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.yellow)
                    .shadow(color: .yellow.opacity(0.5), radius: 20)
                    .scaleEffect(animateIn ? 1.0 : 0.0)

                Text("CAREER SUMMARY")
                    .font(.system(size: 28, weight: .black, design: .monospaced))
                    .foregroundColor(.yellow)

                VStack(spacing: 12) {
                    SummaryRow(label: "Detective", value: game.playerName)
                    SummaryRow(label: "Final Rank", value: game.rank.rawValue)
                    SummaryRow(label: "Cases Completed", value: "\(game.casesCompleted)")
                    SummaryRow(label: "Criminals Caught", value: "\(game.casesWon)")

                    let winRate = game.casesCompleted > 0
                        ? Int(Double(game.casesWon) / Double(game.casesCompleted) * 100) : 0
                    SummaryRow(label: "Success Rate", value: "\(winRate)%")
                }
                .padding(20)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.yellow.opacity(0.05))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 30)

                if game.casesWon >= 12 {
                    Text("You've captured every V.I.L.E. agent, including Carmen Sandiego! You are ACME's greatest detective!")
                        .font(.system(size: 14, design: .monospaced))
                        .foregroundColor(.green)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                }

                Spacer()

                Button(action: { game.returnToMenu() }) {
                    Text("RETURN TO MAIN MENU")
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.yellow)
                        )
                }
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6)) {
                animateIn = true
            }
        }
    }
}

struct SummaryRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
        }
    }
}

struct CelebrationParticles: View {
    @State private var particles: [(CGPoint, Color, Double)] = []

    var body: some View {
        GeometryReader { geo in
            ForEach(0..<particles.count, id: \.self) { i in
                Circle()
                    .fill(particles[i].1)
                    .frame(width: 4, height: 4)
                    .position(particles[i].0)
                    .opacity(particles[i].2)
            }
        }
        .onAppear {
            var rng = SeededRNG(seed: UInt64(Date().timeIntervalSince1970))
            for _ in 0..<50 {
                let x = CGFloat.random(in: 20...350, using: &rng)
                let y = CGFloat.random(in: 50...700, using: &rng)
                let color: Color = [.yellow, .red, .cyan, .green, .orange].randomElement()!
                let opacity = Double.random(in: 0.3...0.8, using: &rng)
                particles.append((CGPoint(x: x, y: y), color, opacity))
            }
        }
    }
}
