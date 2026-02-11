import SwiftUI

struct WarrantView: View {
    @EnvironmentObject var game: GameState
    @State private var selectedSuspect: Suspect?
    @State private var warrenDialogue = ""
    @State private var showWarrenResponse = false

    var matchingSuspects: [Suspect] {
        game.warrantInfo.matchingSuspects(from: Suspect.allSuspects)
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.1, green: 0.08, blue: 0.0), .black],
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
                        .foregroundColor(.yellow)
                    }
                    Spacer()
                    Text("WARRANT OFFICE")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(.yellow)
                    Spacer()
                    // Balance the layout
                    Text("     ").font(.system(size: 14))
                }
                .padding()
                .background(Color.black.opacity(0.5))

                ScrollView {
                    VStack(spacing: 20) {
                        // Warren the Warrant Robot
                        WarrenRobotView(dialogue: warrenDialogue)

                        // Evidence summary
                        VStack(alignment: .leading, spacing: 8) {
                            Text("EVIDENCE ON FILE")
                                .font(.system(size: 14, weight: .bold, design: .monospaced))
                                .foregroundColor(.yellow)

                            let info = game.warrantInfo
                            EvidenceField(label: "Gender", value: info.knownGender?.rawValue)
                            EvidenceField(label: "Hair Color", value: info.knownHairColor?.rawValue)
                            EvidenceField(label: "Accessory", value: info.knownAccessory?.rawValue)
                            EvidenceField(label: "Hobby", value: info.knownHobby?.rawValue)
                            EvidenceField(label: "Build", value: info.knownFeature?.rawValue)

                            Text("\(info.clueCount)/3 evidence pieces collected")
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(info.canIssueWarrant ? .green : .red)
                                .padding(.top, 4)
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.yellow.opacity(0.05))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.yellow.opacity(0.2), lineWidth: 1)
                                )
                        )

                        if game.warrantInfo.canIssueWarrant {
                            // Matching suspects
                            VStack(alignment: .leading, spacing: 12) {
                                Text("MATCHING SUSPECTS (\(matchingSuspects.count))")
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(.yellow)

                                ForEach(matchingSuspects) { suspect in
                                    SuspectRow(
                                        suspect: suspect,
                                        isSelected: selectedSuspect?.id == suspect.id,
                                        onSelect: { selectedSuspect = suspect }
                                    )
                                }
                            }

                            if let selected = selectedSuspect {
                                Button(action: {
                                    game.issueWarrant(for: selected)
                                    warrenDialogue = warrenIssueDialogue(for: selected)
                                    showWarrenResponse = true
                                }) {
                                    HStack {
                                        Image(systemName: "doc.text.fill")
                                        Text("ISSUE WARRANT FOR \(selected.name.uppercased())")
                                    }
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 14)
                                    .frame(maxWidth: .infinity)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(Color.yellow)
                                    )
                                }
                            }

                            if let warrantSuspect = game.warrantIssuedForSuspect {
                                HStack {
                                    Image(systemName: "checkmark.seal.fill")
                                        .foregroundColor(.green)
                                    Text("Active warrant: \(warrantSuspect.name)")
                                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                                        .foregroundColor(.green)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(Color.green.opacity(0.1))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 8)
                                                .stroke(Color.green.opacity(0.3), lineWidth: 1)
                                        )
                                )
                            }
                        } else {
                            Text("Gather more evidence to issue a warrant!")
                                .font(.system(size: 14, design: .monospaced))
                                .foregroundColor(.red)
                                .padding()
                        }
                    }
                    .padding()
                }
            }
        }
        .onAppear {
            warrenDialogue = warrenGreeting()
        }
    }

    func warrenGreeting() -> String {
        let greetings = [
            "BEEP BOOP! Welcome to the Warrant *ADJECTIVE*... I mean, OFFICE! I'm Warren, your *NOUN* assistant!",
            "BZZT! Hello, *PROFESSION*! I am Warren the Warrant Robot, ready to *VERB* some warrants!",
            "WHIRR CLICK! Greetings, detective! Warren here, your *ADJECTIVE* warrant-issuing companion!",
            "BEEP! Warren reporting for *NOUN* duty! Got enough evidence to *VERB* a warrant?"
        ]
        return greetings.randomElement()!
    }

    func warrenIssueDialogue(for suspect: Suspect) -> String {
        let responses = [
            "BEEP BOOP! Warrant *VERB*-ed for \(suspect.name)! That *ADJECTIVE* criminal won't escape now!",
            "BZZT! Processing... DING! One fresh warrant for \(suspect.name), hot off the *NOUN*!",
            "WHIRR! Warrant issued! \(suspect.name) better start *VERB*-ing, because ACME is on the case!"
        ]
        return responses.randomElement()!
    }
}

struct WarrenRobotView: View {
    let dialogue: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Robot icon
            VStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.yellow.opacity(0.15))
                        .frame(width: 60, height: 60)
                    Image(systemName: "cpu.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.yellow)
                }
                Text("WARREN")
                    .font(.system(size: 8, weight: .black, design: .monospaced))
                    .foregroundColor(.yellow)
            }

            // Speech bubble
            VStack(alignment: .leading) {
                Text(dialogue)
                    .font(.system(size: 13, design: .monospaced))
                    .foregroundColor(.yellow)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.yellow.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.yellow.opacity(0.2), lineWidth: 1)
                    )
            )
        }
    }
}

struct EvidenceField: View {
    let label: String
    let value: String?

    var body: some View {
        HStack {
            Text(label + ":")
                .font(.system(size: 12, weight: .bold, design: .monospaced))
                .foregroundColor(.gray)
                .frame(width: 90, alignment: .leading)
            if let v = value {
                Text(v)
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(.white)
            } else {
                Text("???")
                    .font(.system(size: 12, design: .monospaced))
                    .foregroundColor(.gray.opacity(0.5))
            }
        }
    }
}

struct SuspectRow: View {
    let suspect: Suspect
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack {
                Image(systemName: suspect.gender == .male ? "person.fill" : "person.fill")
                    .foregroundColor(isSelected ? .black : .yellow)

                VStack(alignment: .leading, spacing: 2) {
                    Text(suspect.name)
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(isSelected ? .black : .white)
                    Text("\(suspect.gender.rawValue) | \(suspect.hairColor.rawValue) hair | \(suspect.feature.rawValue)")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(isSelected ? .black.opacity(0.7) : .gray)
                }

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.black)
                }
            }
            .padding(10)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isSelected ? Color.yellow : Color.yellow.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.yellow.opacity(isSelected ? 1 : 0.2), lineWidth: 1)
                    )
            )
        }
    }
}
