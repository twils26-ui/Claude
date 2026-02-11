import SwiftUI

struct MainMenuView: View {
    @EnvironmentObject var game: GameState
    @State private var playerName = ""
    @State private var showNameEntry = false
    @State private var titleScale: CGFloat = 0.8
    @State private var titleOpacity: Double = 0

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.0, blue: 0.2),
                    Color(red: 0.05, green: 0.05, blue: 0.15),
                    Color.black
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // World silhouette dots
            WorldDotsBackground()
                .opacity(0.3)

            VStack(spacing: 0) {
                Spacer()

                // Title
                VStack(spacing: 8) {
                    Text("WHERE IN THE WORLD IS")
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                        .foregroundColor(.yellow)
                        .tracking(4)

                    Text("CARMEN")
                        .font(.system(size: 52, weight: .black, design: .serif))
                        .foregroundColor(.red)
                        .shadow(color: .red.opacity(0.6), radius: 10)

                    Text("SANDIEGO")
                        .font(.system(size: 40, weight: .black, design: .serif))
                        .foregroundColor(.red)
                        .shadow(color: .red.opacity(0.6), radius: 8)

                    Text("?")
                        .font(.system(size: 48, weight: .black, design: .serif))
                        .foregroundColor(.yellow)
                }
                .scaleEffect(titleScale)
                .opacity(titleOpacity)

                Spacer()

                // Silhouette of Carmen
                Image(systemName: "figure.stand")
                    .font(.system(size: 80))
                    .foregroundColor(.red.opacity(0.4))
                    .shadow(color: .red.opacity(0.3), radius: 20)

                Spacer()

                if showNameEntry {
                    // Name entry
                    VStack(spacing: 16) {
                        Text("ENTER YOUR NAME, DETECTIVE")
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(.green)

                        TextField("Your Name", text: $playerName)
                            .textFieldStyle(.plain)
                            .font(.system(size: 20, weight: .bold, design: .monospaced))
                            .foregroundColor(.green)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.green.opacity(0.5), lineWidth: 1)
                                    .background(Color.black.opacity(0.5))
                            )
                            .padding(.horizontal, 40)
                            .autocorrectionDisabled()

                        Button(action: {
                            let name = playerName.trimmingCharacters(in: .whitespaces)
                            game.startNewGame(name: name.isEmpty ? "Detective" : name)
                        }) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                Text("START INVESTIGATION")
                            }
                            .font(.system(size: 16, weight: .bold, design: .monospaced))
                            .foregroundColor(.black)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 14)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.yellow)
                            )
                        }
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                } else {
                    Button(action: {
                        withAnimation(.spring(response: 0.5)) {
                            showNameEntry = true
                        }
                    }) {
                        Text("TAP TO BEGIN")
                            .font(.system(size: 18, weight: .bold, design: .monospaced))
                            .foregroundColor(.yellow)
                            .padding()
                            .opacity(titleOpacity)
                    }
                }

                Spacer()
                    .frame(height: 40)

                Text("A V.I.L.E. Production")
                    .font(.system(size: 12, design: .monospaced))
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                titleScale = 1.0
                titleOpacity = 1.0
            }
        }
    }
}

/// Decorative background dots simulating a world map
struct WorldDotsBackground: View {
    var body: some View {
        GeometryReader { geo in
            let dots = generateDots(in: geo.size)
            ForEach(0..<dots.count, id: \.self) { i in
                Circle()
                    .fill(Color.cyan)
                    .frame(width: 2, height: 2)
                    .position(dots[i])
            }
        }
    }

    private func generateDots(in size: CGSize) -> [CGPoint] {
        var points: [CGPoint] = []
        let seed: UInt64 = 42
        var rng = SeededRNG(seed: seed)
        for _ in 0..<150 {
            let x = CGFloat.random(in: 0...size.width, using: &rng)
            let y = CGFloat.random(in: size.height * 0.1...size.height * 0.5, using: &rng)
            points.append(CGPoint(x: x, y: y))
        }
        return points
    }
}

/// Simple seeded RNG for consistent dot placement
struct SeededRNG: RandomNumberGenerator {
    var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9e3779b97f4a7c15
        var z = state
        z = (z ^ (z >> 30)) &* 0xbf58476d1ce4e5b9
        z = (z ^ (z >> 27)) &* 0x94d049bb133111eb
        return z ^ (z >> 31)
    }
}
