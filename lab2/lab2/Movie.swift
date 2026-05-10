struct MovieResponse: Codable {
    let data: [Movie]
}

struct Movie: Codable {
    let id: String?
    let title: String
    let year: String
    let genre: String
    let imdbRating: String
    let poster: String
    
    var rating: Float {
        return Float(imdbRating) ?? 0.0
    }
    
    var releaseYear: Int {
        return Int(year) ?? 2026
    }
    
    var image: String {
        return poster
    }
    
    var genreArray: [String] {
        return genre.components(separatedBy: ", ")
    }
}
