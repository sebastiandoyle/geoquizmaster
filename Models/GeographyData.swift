import Foundation

struct CountryData {
    let name: String
    let capital: String
    let region: Region
    let flagEmoji: String
}

struct GeographyData {
    // Comprehensive database of countries, capitals, and regions
    static let countries: [CountryData] = [
        // Europe
        CountryData(name: "France", capital: "Paris", region: .europe, flagEmoji: "🇫🇷"),
        CountryData(name: "Germany", capital: "Berlin", region: .europe, flagEmoji: "🇩🇪"),
        CountryData(name: "Italy", capital: "Rome", region: .europe, flagEmoji: "🇮🇹"),
        CountryData(name: "Spain", capital: "Madrid", region: .europe, flagEmoji: "🇪🇸"),
        CountryData(name: "United Kingdom", capital: "London", region: .europe, flagEmoji: "🇬🇧"),
        CountryData(name: "Portugal", capital: "Lisbon", region: .europe, flagEmoji: "🇵🇹"),
        CountryData(name: "Netherlands", capital: "Amsterdam", region: .europe, flagEmoji: "🇳🇱"),
        CountryData(name: "Belgium", capital: "Brussels", region: .europe, flagEmoji: "🇧🇪"),
        CountryData(name: "Switzerland", capital: "Bern", region: .europe, flagEmoji: "🇨🇭"),
        CountryData(name: "Austria", capital: "Vienna", region: .europe, flagEmoji: "🇦🇹"),
        CountryData(name: "Poland", capital: "Warsaw", region: .europe, flagEmoji: "🇵🇱"),
        CountryData(name: "Czech Republic", capital: "Prague", region: .europe, flagEmoji: "🇨🇿"),
        CountryData(name: "Hungary", capital: "Budapest", region: .europe, flagEmoji: "🇭🇺"),
        CountryData(name: "Greece", capital: "Athens", region: .europe, flagEmoji: "🇬🇷"),
        CountryData(name: "Sweden", capital: "Stockholm", region: .europe, flagEmoji: "🇸🇪"),
        CountryData(name: "Norway", capital: "Oslo", region: .europe, flagEmoji: "🇳🇴"),
        CountryData(name: "Denmark", capital: "Copenhagen", region: .europe, flagEmoji: "🇩🇰"),
        CountryData(name: "Finland", capital: "Helsinki", region: .europe, flagEmoji: "🇫🇮"),
        CountryData(name: "Ireland", capital: "Dublin", region: .europe, flagEmoji: "🇮🇪"),
        CountryData(name: "Romania", capital: "Bucharest", region: .europe, flagEmoji: "🇷🇴"),
        CountryData(name: "Bulgaria", capital: "Sofia", region: .europe, flagEmoji: "🇧🇬"),
        CountryData(name: "Croatia", capital: "Zagreb", region: .europe, flagEmoji: "🇭🇷"),
        CountryData(name: "Slovenia", capital: "Ljubljana", region: .europe, flagEmoji: "🇸🇮"),
        CountryData(name: "Slovakia", capital: "Bratislava", region: .europe, flagEmoji: "🇸🇰"),
        CountryData(name: "Serbia", capital: "Belgrade", region: .europe, flagEmoji: "🇷🇸"),
        CountryData(name: "Ukraine", capital: "Kyiv", region: .europe, flagEmoji: "🇺🇦"),
        CountryData(name: "Estonia", capital: "Tallinn", region: .europe, flagEmoji: "🇪🇪"),
        CountryData(name: "Latvia", capital: "Riga", region: .europe, flagEmoji: "🇱🇻"),
        CountryData(name: "Lithuania", capital: "Vilnius", region: .europe, flagEmoji: "🇱🇹"),
        CountryData(name: "Iceland", capital: "Reykjavik", region: .europe, flagEmoji: "🇮🇸"),

        // Asia
        CountryData(name: "Japan", capital: "Tokyo", region: .asia, flagEmoji: "🇯🇵"),
        CountryData(name: "China", capital: "Beijing", region: .asia, flagEmoji: "🇨🇳"),
        CountryData(name: "South Korea", capital: "Seoul", region: .asia, flagEmoji: "🇰🇷"),
        CountryData(name: "India", capital: "New Delhi", region: .asia, flagEmoji: "🇮🇳"),
        CountryData(name: "Thailand", capital: "Bangkok", region: .asia, flagEmoji: "🇹🇭"),
        CountryData(name: "Vietnam", capital: "Hanoi", region: .asia, flagEmoji: "🇻🇳"),
        CountryData(name: "Indonesia", capital: "Jakarta", region: .asia, flagEmoji: "🇮🇩"),
        CountryData(name: "Malaysia", capital: "Kuala Lumpur", region: .asia, flagEmoji: "🇲🇾"),
        CountryData(name: "Singapore", capital: "Singapore", region: .asia, flagEmoji: "🇸🇬"),
        CountryData(name: "Philippines", capital: "Manila", region: .asia, flagEmoji: "🇵🇭"),
        CountryData(name: "Pakistan", capital: "Islamabad", region: .asia, flagEmoji: "🇵🇰"),
        CountryData(name: "Bangladesh", capital: "Dhaka", region: .asia, flagEmoji: "🇧🇩"),
        CountryData(name: "Nepal", capital: "Kathmandu", region: .asia, flagEmoji: "🇳🇵"),
        CountryData(name: "Sri Lanka", capital: "Colombo", region: .asia, flagEmoji: "🇱🇰"),
        CountryData(name: "Myanmar", capital: "Naypyidaw", region: .asia, flagEmoji: "🇲🇲"),
        CountryData(name: "Cambodia", capital: "Phnom Penh", region: .asia, flagEmoji: "🇰🇭"),
        CountryData(name: "Laos", capital: "Vientiane", region: .asia, flagEmoji: "🇱🇦"),
        CountryData(name: "Mongolia", capital: "Ulaanbaatar", region: .asia, flagEmoji: "🇲🇳"),
        CountryData(name: "Kazakhstan", capital: "Astana", region: .asia, flagEmoji: "🇰🇿"),
        CountryData(name: "Uzbekistan", capital: "Tashkent", region: .asia, flagEmoji: "🇺🇿"),
        CountryData(name: "Iran", capital: "Tehran", region: .asia, flagEmoji: "🇮🇷"),
        CountryData(name: "Iraq", capital: "Baghdad", region: .asia, flagEmoji: "🇮🇶"),
        CountryData(name: "Saudi Arabia", capital: "Riyadh", region: .asia, flagEmoji: "🇸🇦"),
        CountryData(name: "United Arab Emirates", capital: "Abu Dhabi", region: .asia, flagEmoji: "🇦🇪"),
        CountryData(name: "Israel", capital: "Jerusalem", region: .asia, flagEmoji: "🇮🇱"),
        CountryData(name: "Turkey", capital: "Ankara", region: .asia, flagEmoji: "🇹🇷"),
        CountryData(name: "Jordan", capital: "Amman", region: .asia, flagEmoji: "🇯🇴"),
        CountryData(name: "Lebanon", capital: "Beirut", region: .asia, flagEmoji: "🇱🇧"),
        CountryData(name: "Qatar", capital: "Doha", region: .asia, flagEmoji: "🇶🇦"),
        CountryData(name: "Kuwait", capital: "Kuwait City", region: .asia, flagEmoji: "🇰🇼"),

        // Americas
        CountryData(name: "United States", capital: "Washington D.C.", region: .americas, flagEmoji: "🇺🇸"),
        CountryData(name: "Canada", capital: "Ottawa", region: .americas, flagEmoji: "🇨🇦"),
        CountryData(name: "Mexico", capital: "Mexico City", region: .americas, flagEmoji: "🇲🇽"),
        CountryData(name: "Brazil", capital: "Brasilia", region: .americas, flagEmoji: "🇧🇷"),
        CountryData(name: "Argentina", capital: "Buenos Aires", region: .americas, flagEmoji: "🇦🇷"),
        CountryData(name: "Chile", capital: "Santiago", region: .americas, flagEmoji: "🇨🇱"),
        CountryData(name: "Colombia", capital: "Bogota", region: .americas, flagEmoji: "🇨🇴"),
        CountryData(name: "Peru", capital: "Lima", region: .americas, flagEmoji: "🇵🇪"),
        CountryData(name: "Venezuela", capital: "Caracas", region: .americas, flagEmoji: "🇻🇪"),
        CountryData(name: "Ecuador", capital: "Quito", region: .americas, flagEmoji: "🇪🇨"),
        CountryData(name: "Bolivia", capital: "La Paz", region: .americas, flagEmoji: "🇧🇴"),
        CountryData(name: "Paraguay", capital: "Asuncion", region: .americas, flagEmoji: "🇵🇾"),
        CountryData(name: "Uruguay", capital: "Montevideo", region: .americas, flagEmoji: "🇺🇾"),
        CountryData(name: "Cuba", capital: "Havana", region: .americas, flagEmoji: "🇨🇺"),
        CountryData(name: "Jamaica", capital: "Kingston", region: .americas, flagEmoji: "🇯🇲"),
        CountryData(name: "Costa Rica", capital: "San Jose", region: .americas, flagEmoji: "🇨🇷"),
        CountryData(name: "Panama", capital: "Panama City", region: .americas, flagEmoji: "🇵🇦"),
        CountryData(name: "Guatemala", capital: "Guatemala City", region: .americas, flagEmoji: "🇬🇹"),
        CountryData(name: "Honduras", capital: "Tegucigalpa", region: .americas, flagEmoji: "🇭🇳"),
        CountryData(name: "El Salvador", capital: "San Salvador", region: .americas, flagEmoji: "🇸🇻"),
        CountryData(name: "Nicaragua", capital: "Managua", region: .americas, flagEmoji: "🇳🇮"),
        CountryData(name: "Dominican Republic", capital: "Santo Domingo", region: .americas, flagEmoji: "🇩🇴"),
        CountryData(name: "Haiti", capital: "Port-au-Prince", region: .americas, flagEmoji: "🇭🇹"),
        CountryData(name: "Trinidad and Tobago", capital: "Port of Spain", region: .americas, flagEmoji: "🇹🇹"),
        CountryData(name: "Bahamas", capital: "Nassau", region: .americas, flagEmoji: "🇧🇸"),

        // Africa
        CountryData(name: "Egypt", capital: "Cairo", region: .africa, flagEmoji: "🇪🇬"),
        CountryData(name: "South Africa", capital: "Pretoria", region: .africa, flagEmoji: "🇿🇦"),
        CountryData(name: "Nigeria", capital: "Abuja", region: .africa, flagEmoji: "🇳🇬"),
        CountryData(name: "Kenya", capital: "Nairobi", region: .africa, flagEmoji: "🇰🇪"),
        CountryData(name: "Morocco", capital: "Rabat", region: .africa, flagEmoji: "🇲🇦"),
        CountryData(name: "Ethiopia", capital: "Addis Ababa", region: .africa, flagEmoji: "🇪🇹"),
        CountryData(name: "Ghana", capital: "Accra", region: .africa, flagEmoji: "🇬🇭"),
        CountryData(name: "Tanzania", capital: "Dodoma", region: .africa, flagEmoji: "🇹🇿"),
        CountryData(name: "Algeria", capital: "Algiers", region: .africa, flagEmoji: "🇩🇿"),
        CountryData(name: "Tunisia", capital: "Tunis", region: .africa, flagEmoji: "🇹🇳"),
        CountryData(name: "Uganda", capital: "Kampala", region: .africa, flagEmoji: "🇺🇬"),
        CountryData(name: "Zimbabwe", capital: "Harare", region: .africa, flagEmoji: "🇿🇼"),
        CountryData(name: "Zambia", capital: "Lusaka", region: .africa, flagEmoji: "🇿🇲"),
        CountryData(name: "Senegal", capital: "Dakar", region: .africa, flagEmoji: "🇸🇳"),
        CountryData(name: "Ivory Coast", capital: "Yamoussoukro", region: .africa, flagEmoji: "🇨🇮"),
        CountryData(name: "Cameroon", capital: "Yaounde", region: .africa, flagEmoji: "🇨🇲"),
        CountryData(name: "Angola", capital: "Luanda", region: .africa, flagEmoji: "🇦🇴"),
        CountryData(name: "Mozambique", capital: "Maputo", region: .africa, flagEmoji: "🇲🇿"),
        CountryData(name: "Madagascar", capital: "Antananarivo", region: .africa, flagEmoji: "🇲🇬"),
        CountryData(name: "Rwanda", capital: "Kigali", region: .africa, flagEmoji: "🇷🇼"),
        CountryData(name: "Libya", capital: "Tripoli", region: .africa, flagEmoji: "🇱🇾"),
        CountryData(name: "Sudan", capital: "Khartoum", region: .africa, flagEmoji: "🇸🇩"),
        CountryData(name: "Botswana", capital: "Gaborone", region: .africa, flagEmoji: "🇧🇼"),
        CountryData(name: "Namibia", capital: "Windhoek", region: .africa, flagEmoji: "🇳🇦"),
        CountryData(name: "Mauritius", capital: "Port Louis", region: .africa, flagEmoji: "🇲🇺"),

        // Oceania
        CountryData(name: "Australia", capital: "Canberra", region: .oceania, flagEmoji: "🇦🇺"),
        CountryData(name: "New Zealand", capital: "Wellington", region: .oceania, flagEmoji: "🇳🇿"),
        CountryData(name: "Papua New Guinea", capital: "Port Moresby", region: .oceania, flagEmoji: "🇵🇬"),
        CountryData(name: "Fiji", capital: "Suva", region: .oceania, flagEmoji: "🇫🇯"),
        CountryData(name: "Solomon Islands", capital: "Honiara", region: .oceania, flagEmoji: "🇸🇧"),
        CountryData(name: "Vanuatu", capital: "Port Vila", region: .oceania, flagEmoji: "🇻🇺"),
        CountryData(name: "Samoa", capital: "Apia", region: .oceania, flagEmoji: "🇼🇸"),
        CountryData(name: "Tonga", capital: "Nukualofa", region: .oceania, flagEmoji: "🇹🇴"),
        CountryData(name: "Kiribati", capital: "Tarawa", region: .oceania, flagEmoji: "🇰🇮"),
        CountryData(name: "Palau", capital: "Ngerulmud", region: .oceania, flagEmoji: "🇵🇼"),
    ]

    // MARK: - Question Generators

    static func generateCapitalQuestion(preferredRegions: Set<Region>? = nil) -> Question {
        let filtered = preferredRegions != nil && !preferredRegions!.isEmpty
            ? countries.filter { preferredRegions!.contains($0.region) }
            : countries

        guard let correct = filtered.randomElement() else {
            return generateCapitalQuestion() // Fallback to all regions
        }

        let wrongCapitals = countries
            .filter { $0.capital != correct.capital }
            .shuffled()
            .prefix(3)
            .map { $0.capital }

        return Question(
            category: .capitals,
            questionText: "What is the capital of \(correct.name)?",
            correctAnswer: correct.capital,
            wrongAnswers: Array(wrongCapitals),
            difficulty: .medium,
            region: correct.region
        )
    }

    static func generateCountryFromCapitalQuestion(preferredRegions: Set<Region>? = nil) -> Question {
        let filtered = preferredRegions != nil && !preferredRegions!.isEmpty
            ? countries.filter { preferredRegions!.contains($0.region) }
            : countries

        guard let correct = filtered.randomElement() else {
            return generateCountryFromCapitalQuestion()
        }

        let wrongCountries = countries
            .filter { $0.name != correct.name }
            .shuffled()
            .prefix(3)
            .map { $0.name }

        return Question(
            category: .countries,
            questionText: "\(correct.capital) is the capital of which country?",
            correctAnswer: correct.name,
            wrongAnswers: Array(wrongCountries),
            difficulty: .medium,
            region: correct.region
        )
    }

    static func generateFlagQuestion(preferredRegions: Set<Region>? = nil) -> Question {
        let filtered = preferredRegions != nil && !preferredRegions!.isEmpty
            ? countries.filter { preferredRegions!.contains($0.region) }
            : countries

        guard let correct = filtered.randomElement() else {
            return generateFlagQuestion()
        }

        let wrongCountries = countries
            .filter { $0.name != correct.name }
            .shuffled()
            .prefix(3)
            .map { $0.name }

        return Question(
            category: .flags,
            questionText: "Which country does this flag \(correct.flagEmoji) belong to?",
            correctAnswer: correct.name,
            wrongAnswers: Array(wrongCountries),
            difficulty: .medium,
            region: correct.region
        )
    }

    static func generateRegionQuestion() -> Question {
        guard let correct = countries.randomElement() else {
            fatalError("No countries available")
        }

        let wrongRegions = Region.allCases
            .filter { $0 != correct.region }
            .shuffled()
            .prefix(3)
            .map { $0.rawValue }

        return Question(
            category: .borders,
            questionText: "In which region is \(correct.name) located?",
            correctAnswer: correct.region.rawValue,
            wrongAnswers: Array(wrongRegions),
            difficulty: .easy,
            region: correct.region
        )
    }

    static let landmarks: [(name: String, country: String, region: Region)] = [
        ("Eiffel Tower", "France", .europe),
        ("Colosseum", "Italy", .europe),
        ("Big Ben", "United Kingdom", .europe),
        ("Sagrada Familia", "Spain", .europe),
        ("Brandenburg Gate", "Germany", .europe),
        ("Acropolis", "Greece", .europe),
        ("Great Wall", "China", .asia),
        ("Taj Mahal", "India", .asia),
        ("Mount Fuji", "Japan", .asia),
        ("Angkor Wat", "Cambodia", .asia),
        ("Burj Khalifa", "United Arab Emirates", .asia),
        ("Petronas Towers", "Malaysia", .asia),
        ("Statue of Liberty", "United States", .americas),
        ("Christ the Redeemer", "Brazil", .americas),
        ("Machu Picchu", "Peru", .americas),
        ("Chichen Itza", "Mexico", .americas),
        ("CN Tower", "Canada", .americas),
        ("Golden Gate Bridge", "United States", .americas),
        ("Pyramids of Giza", "Egypt", .africa),
        ("Victoria Falls", "Zimbabwe", .africa),
        ("Table Mountain", "South Africa", .africa),
        ("Sydney Opera House", "Australia", .oceania),
        ("Uluru", "Australia", .oceania),
        ("Sky Tower", "New Zealand", .oceania),
    ]

    static func generateLandmarkQuestion() -> Question {
        guard let correct = landmarks.randomElement() else {
            fatalError("No landmarks available")
        }

        let wrongCountries = landmarks
            .filter { $0.country != correct.country }
            .shuffled()
            .prefix(3)
            .map { $0.country }

        return Question(
            category: .landmarks,
            questionText: "In which country is the \(correct.name) located?",
            correctAnswer: correct.country,
            wrongAnswers: Array(wrongCountries),
            difficulty: .medium,
            region: correct.region
        )
    }

    // MARK: - Quiz Generation

    static func generateQuiz(category: QuizCategory, count: Int = 10, preferredRegions: Set<Region>? = nil) -> [Question] {
        var questions: [Question] = []

        for _ in 0..<count {
            let question: Question
            switch category {
            case .capitals:
                question = generateCapitalQuestion(preferredRegions: preferredRegions)
            case .countries:
                question = generateCountryFromCapitalQuestion(preferredRegions: preferredRegions)
            case .flags:
                question = generateFlagQuestion(preferredRegions: preferredRegions)
            case .borders:
                question = generateRegionQuestion()
            case .landmarks:
                question = generateLandmarkQuestion()
            }
            questions.append(question)
        }

        return questions
    }

    // Easy demo question for onboarding
    static func getEasyDemoQuestion() -> Question {
        return Question(
            category: .capitals,
            questionText: "What is the capital of France?",
            correctAnswer: "Paris",
            wrongAnswers: ["London", "Berlin", "Madrid"],
            difficulty: .easy,
            region: .europe
        )
    }
}
