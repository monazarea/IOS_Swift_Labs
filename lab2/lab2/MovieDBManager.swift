import Foundation
import SQLite3

class MovieDBManager {
    static let shared = MovieDBManager()
    
    private var db: OpaquePointer?
    
    private init() {
        openDatabase()
        createTable()
    }
    
    private func openDatabase() {
        let fileURL = try! FileManager.default
            .url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            .appendingPathComponent("MoviesDB.sqlite")
        
        if sqlite3_open(fileURL.path, &db) != SQLITE_OK {
            print("Error opening database")
        }
    }
    
    private func createTable() {
        let createTableString = "CREATE TABLE IF NOT EXISTS Movie(Id INTEGER PRIMARY KEY AUTOINCREMENT, Title TEXT, Image TEXT, Rating REAL, Year INTEGER, Genre TEXT);"
        
        if sqlite3_exec(db, createTableString, nil, nil, nil) != SQLITE_OK {
            print("Error creating table")
        }
    }
    
    func addMovie(movie: Movie) {
        let insertStatementString = "INSERT INTO Movie (Title, Image, Rating, Year, Genre) VALUES (?, ?, ?, ?, ?);"
        var insertStatement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
            sqlite3_bind_text(insertStatement, 1, (movie.title as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 2, (movie.poster as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 3, (movie.imdbRating as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 4, (movie.year as NSString).utf8String, -1, nil)
            sqlite3_bind_text(insertStatement, 5, (movie.genre as NSString).utf8String, -1, nil)
            
            if sqlite3_step(insertStatement) == SQLITE_DONE {
                print("Successfully inserted movie offline.")
            }
        }
        sqlite3_finalize(insertStatement)
    }

    func fetchMovies() -> [Movie] {
        let queryStatementString = "SELECT * FROM Movie;"
        var queryStatement: OpaquePointer?
        var movies: [Movie] = []
        
        if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {
            while sqlite3_step(queryStatement) == SQLITE_ROW {
                let title = String(cString: sqlite3_column_text(queryStatement, 1))
                let poster = String(cString: sqlite3_column_text(queryStatement, 2))
                let rating = String(cString: sqlite3_column_text(queryStatement, 3))
                let year = String(cString: sqlite3_column_text(queryStatement, 4))
                let genre = String(cString: sqlite3_column_text(queryStatement, 5))
                
                movies.append(Movie(id: nil, title: title, year: year, genre: genre, imdbRating: rating, poster: poster))
            }
        }
        sqlite3_finalize(queryStatement)
        return movies
    }
}
