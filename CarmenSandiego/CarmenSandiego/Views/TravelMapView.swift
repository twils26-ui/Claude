import SwiftUI

struct TravelMapView: View {
    @EnvironmentObject var game: GameState
    @State private var searchText = ""

    var filteredCities: [City] {
        let destinations = game.availableDestinations
        if searchText.isEmpty { return destinations }
        return destinations.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.country.localizedCaseInsensitiveContains(searchText) ||
            $0.continent.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.0, green: 0.05, blue: 0.15), .black],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { game.currentScreen = .city }) {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("BACK")
                        }
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(.cyan)
                    }

                    Spacer()

                    HStack(spacing: 6) {
                        Image(systemName: "fuelpump.fill")
                            .foregroundColor(game.fuel > 8 ? .green : .red)
                        Text("\(game.fuel) FUEL")
                            .font(.system(size: 16, weight: .bold, design: .monospaced))
                            .foregroundColor(game.fuel > 8 ? .green : .red)
                    }
                }
                .padding()
                .background(Color.black.opacity(0.5))

                // World map visualization
                MiniWorldMap()
                    .frame(height: 180)
                    .padding(.horizontal)

                // Search
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search city or country...", text: $searchText)
                        .font(.system(size: 14, design: .monospaced))
                        .foregroundColor(.white)
                        .autocorrectionDisabled()
                }
                .padding(10)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white.opacity(0.05))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.cyan.opacity(0.2), lineWidth: 1)
                        )
                )
                .padding(.horizontal)
                .padding(.top, 8)

                // Destination list
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(filteredCities) { city in
                            DestinationRow(city: city)
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

struct DestinationRow: View {
    @EnvironmentObject var game: GameState
    let city: City
    @State private var showConfirm = false

    var fuelCost: Int {
        game.playerCity?.fuelCost(to: city) ?? 0
    }

    var canAfford: Bool {
        fuelCost <= game.fuel
    }

    var body: some View {
        Button(action: {
            if canAfford {
                showConfirm = true
            }
        }) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(city.name.uppercased())
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(canAfford ? .white : .gray)
                    Text(city.country)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(canAfford ? .cyan : .gray.opacity(0.5))
                }

                Spacer()

                // Visited indicator
                if game.visitedCities.contains(city.id) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green.opacity(0.5))
                        .font(.system(size: 12))
                }

                // Fuel cost
                HStack(spacing: 4) {
                    Image(systemName: "fuelpump")
                        .font(.system(size: 12))
                    Text("\(fuelCost)")
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                }
                .foregroundColor(canAfford ? .yellow : .red)
                .frame(width: 60)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(canAfford ? 0.05 : 0.02))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.cyan.opacity(canAfford ? 0.15 : 0.05), lineWidth: 1)
                    )
            )
        }
        .disabled(!canAfford)
        .alert("Travel to \(city.name)?", isPresented: $showConfirm) {
            Button("Cancel", role: .cancel) {}
            Button("Fly There") {
                game.travelTo(city: city)
            }
        } message: {
            Text("This will cost \(fuelCost) fuel. You have \(game.fuel) remaining.")
        }
    }
}

struct MiniWorldMap: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Grid lines
                ForEach(0..<5) { i in
                    let y = geo.size.height * CGFloat(i) / 4
                    Path { p in
                        p.move(to: CGPoint(x: 0, y: y))
                        p.addLine(to: CGPoint(x: geo.size.width, y: y))
                    }
                    .stroke(Color.cyan.opacity(0.1), lineWidth: 0.5)
                }
                ForEach(0..<7) { i in
                    let x = geo.size.width * CGFloat(i) / 6
                    Path { p in
                        p.move(to: CGPoint(x: x, y: 0))
                        p.addLine(to: CGPoint(x: x, y: geo.size.height))
                    }
                    .stroke(Color.cyan.opacity(0.1), lineWidth: 0.5)
                }

                // City dots
                ForEach(City.allCities) { city in
                    let pos = mapPosition(for: city, in: geo.size)
                    let isPlayer = city.id == game.playerCity?.id
                    let isVisited = game.visitedCities.contains(city.id)

                    Circle()
                        .fill(isPlayer ? Color.yellow : (isVisited ? Color.green.opacity(0.6) : Color.cyan.opacity(0.3)))
                        .frame(width: isPlayer ? 8 : 4, height: isPlayer ? 8 : 4)
                        .position(pos)

                    if isPlayer {
                        Circle()
                            .stroke(Color.yellow.opacity(0.4), lineWidth: 1)
                            .frame(width: 16, height: 16)
                            .position(pos)
                    }
                }

                // Player city label
                if let pc = game.playerCity {
                    let pos = mapPosition(for: pc, in: geo.size)
                    Text(pc.name)
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(.yellow)
                        .position(x: pos.x, y: pos.y - 12)
                }
            }
        }
        .background(Color.black.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.cyan.opacity(0.2), lineWidth: 1)
        )
    }

    func mapPosition(for city: City, in size: CGSize) -> CGPoint {
        // Simple Mercator-like projection
        let x = (city.longitude + 180) / 360 * size.width
        let y = (90 - city.latitude) / 180 * size.height
        return CGPoint(x: x, y: y)
    }
}
