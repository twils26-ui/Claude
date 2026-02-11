import Foundation

struct StolenItem: Identifiable, Codable {
    let id: String
    let name: String
    let origin: String
    let description: String

    static let allItems: [StolenItem] = [
        StolenItem(id: "mona_lisa", name: "The Mona Lisa",
                   origin: "Paris", description: "Leonardo da Vinci's enigmatic masterpiece"),
        StolenItem(id: "crown_jewels", name: "The Crown Jewels",
                   origin: "London", description: "The priceless regalia of the British monarchy"),
        StolenItem(id: "rosetta_stone", name: "The Rosetta Stone",
                   origin: "Cairo", description: "The key to deciphering ancient Egyptian hieroglyphs"),
        StolenItem(id: "samurai_sword", name: "A Legendary Samurai Sword",
                   origin: "Tokyo", description: "A 500-year-old katana of a legendary shogun"),
        StolenItem(id: "terracotta", name: "Terracotta Warrior Statue",
                   origin: "Beijing", description: "One of the original terracotta soldiers of Emperor Qin"),
        StolenItem(id: "kohinoor", name: "The Koh-i-Noor Diamond",
                   origin: "New Delhi", description: "One of the largest cut diamonds in the world"),
        StolenItem(id: "faberge", name: "A Fabergé Egg",
                   origin: "Moscow", description: "An ornate jeweled egg crafted for Russian royalty"),
        StolenItem(id: "liberty_torch", name: "The Statue of Liberty's Torch",
                   origin: "New York", description: "The flame of freedom from Lady Liberty herself"),
        StolenItem(id: "carnival_crown", name: "The Carnival Queen's Crown",
                   origin: "Rio de Janeiro", description: "A dazzling gem-encrusted crown worn at Carnival"),
        StolenItem(id: "opera_chandelier", name: "The Opera House Chandelier",
                   origin: "Sydney", description: "A magnificent crystal chandelier from the Sydney Opera House"),
        StolenItem(id: "golden_mask", name: "The Golden Mask of Tutankhamun",
                   origin: "Cairo", description: "The iconic golden death mask of the boy pharaoh"),
        StolenItem(id: "jade_buddha", name: "The Jade Buddha",
                   origin: "Bangkok", description: "A sacred emerald Buddha statue from the Grand Palace"),
        StolenItem(id: "incan_gold", name: "Incan Gold Idol",
                   origin: "Lima", description: "A golden idol from the lost city of the Incas"),
        StolenItem(id: "aztec_calendar", name: "The Aztec Sun Stone",
                   origin: "Mexico City", description: "The massive carved calendar of the Aztec empire"),
        StolenItem(id: "hagia_mosaic", name: "A Byzantine Mosaic",
                   origin: "Istanbul", description: "A priceless mosaic panel from the Hagia Sophia"),
        StolenItem(id: "parthenon_marble", name: "Parthenon Marble Relief",
                   origin: "Athens", description: "An ancient sculptured marble from the Parthenon frieze"),
        StolenItem(id: "brandenburg_eagle", name: "The Brandenburg Eagle",
                   origin: "Berlin", description: "A golden eagle sculpture from atop the Brandenburg Gate"),
        StolenItem(id: "viking_helmet", name: "A Viking Chieftain's Helmet",
                   origin: "Oslo", description: "An ancient horned helmet from a legendary Viking king"),
        StolenItem(id: "book_of_kells", name: "The Book of Kells",
                   origin: "Dublin", description: "An illuminated medieval manuscript of extraordinary beauty"),
        StolenItem(id: "korean_celadon", name: "A Goryeo Celadon Vase",
                   origin: "Seoul", description: "An exquisite jade-green pottery masterpiece from ancient Korea")
    ]
}
