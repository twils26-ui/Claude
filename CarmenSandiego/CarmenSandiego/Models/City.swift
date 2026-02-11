import Foundation

struct City: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let country: String
    let continent: String
    let latitude: Double
    let longitude: Double
    let landmark: String
    let description: String
    let currency: String
    let language: String
    let flagColors: [String]

    var displayName: String {
        "\(name), \(country)"
    }

    func distance(to other: City) -> Double {
        let earthRadius = 6371.0
        let dLat = (other.latitude - latitude) * .pi / 180
        let dLon = (other.longitude - longitude) * .pi / 180
        let a = sin(dLat / 2) * sin(dLat / 2) +
                 cos(latitude * .pi / 180) * cos(other.latitude * .pi / 180) *
                 sin(dLon / 2) * sin(dLon / 2)
        let c = 2 * atan2(sqrt(a), sqrt(1 - a))
        return earthRadius * c
    }

    /// Fuel cost to travel to another city (1 fuel per 500km)
    func fuelCost(to other: City) -> Int {
        max(1, Int(ceil(distance(to: other) / 500.0)))
    }

    static let allCities: [City] = [
        City(id: "london", name: "London", country: "England", continent: "Europe",
             latitude: 51.5074, longitude: -0.1278, landmark: "Big Ben",
             description: "The fog-covered capital of England, home to the Thames and royal palaces.",
             currency: "Pound", language: "English", flagColors: ["Red", "White", "Blue"]),
        City(id: "paris", name: "Paris", country: "France", continent: "Europe",
             latitude: 48.8566, longitude: 2.3522, landmark: "Eiffel Tower",
             description: "The City of Light, famous for art, cuisine, and the Seine.",
             currency: "Euro", language: "French", flagColors: ["Blue", "White", "Red"]),
        City(id: "rome", name: "Rome", country: "Italy", continent: "Europe",
             latitude: 41.9028, longitude: 12.4964, landmark: "Colosseum",
             description: "The Eternal City, once the heart of a vast empire.",
             currency: "Euro", language: "Italian", flagColors: ["Green", "White", "Red"]),
        City(id: "cairo", name: "Cairo", country: "Egypt", continent: "Africa",
             latitude: 30.0444, longitude: 31.2357, landmark: "Great Pyramids",
             description: "Ancient city on the Nile, gateway to the Pyramids of Giza.",
             currency: "Egyptian Pound", language: "Arabic", flagColors: ["Red", "White", "Black"]),
        City(id: "tokyo", name: "Tokyo", country: "Japan", continent: "Asia",
             latitude: 35.6762, longitude: 139.6503, landmark: "Tokyo Tower",
             description: "A dazzling metropolis blending ancient tradition and cutting-edge technology.",
             currency: "Yen", language: "Japanese", flagColors: ["White", "Red"]),
        City(id: "beijing", name: "Beijing", country: "China", continent: "Asia",
             latitude: 39.9042, longitude: 116.4074, landmark: "Forbidden City",
             description: "The sprawling capital of China, steeped in imperial history.",
             currency: "Yuan", language: "Mandarin", flagColors: ["Red", "Yellow"]),
        City(id: "newdelhi", name: "New Delhi", country: "India", continent: "Asia",
             latitude: 28.6139, longitude: 77.2090, landmark: "Taj Mahal",
             description: "A vibrant capital where ancient temples meet modern bustle.",
             currency: "Rupee", language: "Hindi", flagColors: ["Orange", "White", "Green"]),
        City(id: "moscow", name: "Moscow", country: "Russia", continent: "Europe",
             latitude: 55.7558, longitude: 37.6173, landmark: "Kremlin",
             description: "The vast Russian capital, known for its onion domes and Red Square.",
             currency: "Ruble", language: "Russian", flagColors: ["White", "Blue", "Red"]),
        City(id: "newyork", name: "New York", country: "USA", continent: "North America",
             latitude: 40.7128, longitude: -74.0060, landmark: "Statue of Liberty",
             description: "The city that never sleeps, a towering metropolis of culture and commerce.",
             currency: "Dollar", language: "English", flagColors: ["Red", "White", "Blue"]),
        City(id: "rio", name: "Rio de Janeiro", country: "Brazil", continent: "South America",
             latitude: -22.9068, longitude: -43.1729, landmark: "Christ the Redeemer",
             description: "A colorful city of samba, sun-kissed beaches, and Sugarloaf Mountain.",
             currency: "Real", language: "Portuguese", flagColors: ["Green", "Yellow", "Blue"]),
        City(id: "sydney", name: "Sydney", country: "Australia", continent: "Oceania",
             latitude: -33.8688, longitude: 151.2093, landmark: "Opera House",
             description: "A harbor city famous for its iconic Opera House and sunny beaches.",
             currency: "Australian Dollar", language: "English", flagColors: ["Blue", "Red", "White"]),
        City(id: "nairobi", name: "Nairobi", country: "Kenya", continent: "Africa",
             latitude: -1.2921, longitude: 36.8219, landmark: "Nairobi National Park",
             description: "A bustling East African city on the edge of vast wildlife reserves.",
             currency: "Kenyan Shilling", language: "Swahili", flagColors: ["Black", "Red", "Green"]),
        City(id: "bangkok", name: "Bangkok", country: "Thailand", continent: "Asia",
             latitude: 13.7563, longitude: 100.5018, landmark: "Grand Palace",
             description: "A city of golden temples, floating markets, and vibrant street life.",
             currency: "Baht", language: "Thai", flagColors: ["Red", "White", "Blue"]),
        City(id: "lima", name: "Lima", country: "Peru", continent: "South America",
             latitude: -12.0464, longitude: -77.0428, landmark: "Machu Picchu",
             description: "The colonial capital of Peru, gateway to ancient Incan wonders.",
             currency: "Sol", language: "Spanish", flagColors: ["Red", "White"]),
        City(id: "mexico", name: "Mexico City", country: "Mexico", continent: "North America",
             latitude: 19.4326, longitude: -99.1332, landmark: "Aztec Templo Mayor",
             description: "A sprawling capital built on the ruins of the Aztec empire.",
             currency: "Peso", language: "Spanish", flagColors: ["Green", "White", "Red"]),
        City(id: "istanbul", name: "Istanbul", country: "Turkey", continent: "Europe",
             latitude: 41.0082, longitude: 28.9784, landmark: "Hagia Sophia",
             description: "A city straddling two continents, rich with Ottoman and Byzantine history.",
             currency: "Lira", language: "Turkish", flagColors: ["Red", "White"]),
        City(id: "athens", name: "Athens", country: "Greece", continent: "Europe",
             latitude: 37.9838, longitude: 23.7275, landmark: "Parthenon",
             description: "The cradle of Western civilization, crowned by the ancient Acropolis.",
             currency: "Euro", language: "Greek", flagColors: ["Blue", "White"]),
        City(id: "berlin", name: "Berlin", country: "Germany", continent: "Europe",
             latitude: 52.5200, longitude: 13.4050, landmark: "Brandenburg Gate",
             description: "A city reborn from division, now a hub of art and innovation.",
             currency: "Euro", language: "German", flagColors: ["Black", "Red", "Yellow"]),
        City(id: "buenos_aires", name: "Buenos Aires", country: "Argentina", continent: "South America",
             latitude: -34.6037, longitude: -58.3816, landmark: "Casa Rosada",
             description: "The Paris of South America, famous for tango and grand boulevards.",
             currency: "Argentine Peso", language: "Spanish", flagColors: ["Blue", "White"]),
        City(id: "marrakech", name: "Marrakech", country: "Morocco", continent: "Africa",
             latitude: 31.6295, longitude: -7.9811, landmark: "Jemaa el-Fnaa",
             description: "A sensory feast of souks, spices, and desert sunsets.",
             currency: "Dirham", language: "Arabic", flagColors: ["Red", "Green"]),
        City(id: "kathmandu", name: "Kathmandu", country: "Nepal", continent: "Asia",
             latitude: 27.7172, longitude: 85.3240, landmark: "Boudhanath Stupa",
             description: "A mystical valley city at the foot of the mighty Himalayas.",
             currency: "Nepalese Rupee", language: "Nepali", flagColors: ["Red", "Blue"]),
        City(id: "oslo", name: "Oslo", country: "Norway", continent: "Europe",
             latitude: 59.9139, longitude: 10.7522, landmark: "Viking Ship Museum",
             description: "A fjord-side capital with Viking heritage and northern lights.",
             currency: "Krone", language: "Norwegian", flagColors: ["Red", "White", "Blue"]),
        City(id: "havana", name: "Havana", country: "Cuba", continent: "North America",
             latitude: 23.1136, longitude: -82.3666, landmark: "El Capitolio",
             description: "A colorful Caribbean capital of vintage cars and salsa rhythms.",
             currency: "Cuban Peso", language: "Spanish", flagColors: ["Blue", "White", "Red"]),
        City(id: "lagos", name: "Lagos", country: "Nigeria", continent: "Africa",
             latitude: 6.5244, longitude: 3.3792, landmark: "National Theatre",
             description: "Africa's largest city, a pulsing hub of commerce and Nollywood.",
             currency: "Naira", language: "English", flagColors: ["Green", "White"]),
        City(id: "seoul", name: "Seoul", country: "South Korea", continent: "Asia",
             latitude: 37.5665, longitude: 126.9780, landmark: "Gyeongbokgung Palace",
             description: "A high-tech capital where ancient palaces meet neon-lit streets.",
             currency: "Won", language: "Korean", flagColors: ["White", "Red", "Blue", "Black"]),
        City(id: "stockholm", name: "Stockholm", country: "Sweden", continent: "Europe",
             latitude: 59.3293, longitude: 18.0686, landmark: "Vasa Museum",
             description: "A beautiful city spread across fourteen islands in the Baltic Sea.",
             currency: "Swedish Krona", language: "Swedish", flagColors: ["Blue", "Yellow"]),
        City(id: "bogota", name: "Bogota", country: "Colombia", continent: "South America",
             latitude: 4.7110, longitude: -74.0721, landmark: "Gold Museum",
             description: "A high-altitude capital known for emeralds, coffee, and colonial charm.",
             currency: "Colombian Peso", language: "Spanish", flagColors: ["Yellow", "Blue", "Red"]),
        City(id: "lisbon", name: "Lisbon", country: "Portugal", continent: "Europe",
             latitude: 38.7223, longitude: -9.1393, landmark: "Belem Tower",
             description: "A hilly coastal city of explorers, pastéis de nata, and fado music.",
             currency: "Euro", language: "Portuguese", flagColors: ["Green", "Red"]),
        City(id: "dublin", name: "Dublin", country: "Ireland", continent: "Europe",
             latitude: 53.3498, longitude: -6.2603, landmark: "Trinity College",
             description: "A literary capital of pubs, poets, and Celtic heritage.",
             currency: "Euro", language: "English", flagColors: ["Green", "White", "Orange"]),
        City(id: "montreal", name: "Montreal", country: "Canada", continent: "North America",
             latitude: 45.5017, longitude: -73.5673, landmark: "Notre-Dame Basilica",
             description: "A bilingual city of cobblestone streets, poutine, and jazz festivals.",
             currency: "Canadian Dollar", language: "French", flagColors: ["Red", "White"])
    ]
}
