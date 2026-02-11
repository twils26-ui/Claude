import SwiftUI

struct ContentView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            switch game.currentScreen {
            case .mainMenu:
                MainMenuView()
            case .briefing:
                BriefingView()
            case .city:
                CityView()
            case .travelMap:
                TravelMapView()
            case .warrant:
                WarrantView()
            case .arrest:
                ArrestView()
            case .caseResult:
                CaseResultView()
            case .gameOver:
                GameOverView()
            case .careerSummary:
                CareerSummaryView()
            }
        }
        .preferredColorScheme(.dark)
    }
}
