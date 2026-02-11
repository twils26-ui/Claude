import Foundation

enum HairColor: String, CaseIterable, Codable {
    case black = "Black"
    case brown = "Brown"
    case blonde = "Blonde"
    case red = "Red"
    case gray = "Gray"
}

enum Gender: String, CaseIterable, Codable {
    case male = "Male"
    case female = "Female"
}

enum Accessory: String, CaseIterable, Codable {
    case earring = "Earring"
    case tattoo = "Tattoo"
    case scar = "Scar"
    case glasses = "Glasses"
    case ring = "Ring"
}

enum Hobby: String, CaseIterable, Codable {
    case tennis = "Tennis"
    case skiing = "Skiing"
    case surfing = "Surfing"
    case painting = "Painting"
    case chess = "Chess"
    case music = "Music"
    case cooking = "Cooking"
    case mountaineering = "Mountaineering"
}

enum Feature: String, CaseIterable, Codable {
    case tall = "Tall"
    case short = "Short"
    case heavy = "Heavy"
    case thin = "Thin"
}

struct Suspect: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let gender: Gender
    let hairColor: HairColor
    let accessory: Accessory
    let hobby: Hobby
    let feature: Feature

    var pronounSubject: String { gender == .male ? "He" : "She" }
    var pronounObject: String { gender == .male ? "him" : "her" }
    var pronounPossessive: String { gender == .male ? "His" : "Her" }

    static let allSuspects: [Suspect] = [
        Suspect(id: "anita_bath", name: "Anita Bath", gender: .female,
                hairColor: .red, accessory: .earring, hobby: .surfing, feature: .tall),
        Suspect(id: "art_schrival", name: "Art Schrival", gender: .male,
                hairColor: .brown, accessory: .scar, hobby: .painting, feature: .thin),
        Suspect(id: "dinah_myte", name: "Dinah Myte", gender: .female,
                hairColor: .blonde, accessory: .tattoo, hobby: .skiing, feature: .short),
        Suspect(id: "hal_tosis", name: "Hal E. Tosis", gender: .male,
                hairColor: .black, accessory: .glasses, hobby: .chess, feature: .heavy),
        Suspect(id: "ivanna_steele", name: "Ivanna Steele", gender: .female,
                hairColor: .black, accessory: .ring, hobby: .tennis, feature: .tall),
        Suspect(id: "jack_cheez", name: "Jack Cheez", gender: .male,
                hairColor: .blonde, accessory: .earring, hobby: .cooking, feature: .heavy),
        Suspect(id: "barry_koodah", name: "Barry Koodah", gender: .male,
                hairColor: .brown, accessory: .tattoo, hobby: .surfing, feature: .tall),
        Suspect(id: "dee_pockets", name: "Dee Pockets", gender: .female,
                hairColor: .gray, accessory: .glasses, hobby: .chess, feature: .thin),
        Suspect(id: "flo_eddy", name: "Flo N. Eddy", gender: .female,
                hairColor: .brown, accessory: .scar, hobby: .music, feature: .short),
        Suspect(id: "herb_aside", name: "Herb Aside", gender: .male,
                hairColor: .red, accessory: .ring, hobby: .cooking, feature: .thin),
        Suspect(id: "indy_slammer", name: "Indy Slammer", gender: .male,
                hairColor: .black, accessory: .scar, hobby: .mountaineering, feature: .heavy),
        Suspect(id: "kay_serrah", name: "Kay Serrah-Serrah", gender: .female,
                hairColor: .blonde, accessory: .earring, hobby: .music, feature: .tall),
        Suspect(id: "ken_sparadigm", name: "Ken U. Sparadigm", gender: .male,
                hairColor: .gray, accessory: .glasses, hobby: .tennis, feature: .short),
        Suspect(id: "les_cash", name: "Les Cash", gender: .male,
                hairColor: .red, accessory: .tattoo, hobby: .skiing, feature: .tall),
        Suspect(id: "lisa_carr", name: "Lisa Carr", gender: .female,
                hairColor: .black, accessory: .ring, hobby: .painting, feature: .thin),
        Suspect(id: "lou_pole", name: "Lou Pole", gender: .male,
                hairColor: .brown, accessory: .earring, hobby: .mountaineering, feature: .heavy),
        Suspect(id: "jerri_riggs", name: "Jerri Riggs", gender: .female,
                hairColor: .red, accessory: .tattoo, hobby: .skiing, feature: .short),
        Suspect(id: "don_hout", name: "Don N. Hout", gender: .male,
                hairColor: .gray, accessory: .scar, hobby: .cooking, feature: .thin),
        Suspect(id: "leia_land", name: "Leia D. Land", gender: .female,
                hairColor: .blonde, accessory: .glasses, hobby: .tennis, feature: .heavy),
        Suspect(id: "auntie_matter", name: "Auntie Matter", gender: .female,
                hairColor: .gray, accessory: .ring, hobby: .chess, feature: .short),
        // Carmen herself is the final boss
        Suspect(id: "carmen", name: "Carmen Sandiego", gender: .female,
                hairColor: .black, accessory: .earring, hobby: .painting, feature: .tall)
    ]
}
