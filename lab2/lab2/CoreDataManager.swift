import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()
    
    let persistentContainer: NSPersistentContainer
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "MovieModel")
        persistentContainer.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
    }
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                print("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
    
    func saveMovie(from movie: Movie) {
        let entity = MovieEntity(context: context)
        entity.id = movie.id
        entity.title = movie.title
        entity.year = movie.year
        entity.genre = movie.genre
        entity.imdbRating = movie.imdbRating
        entity.poster = movie.poster
        
        saveContext()
    }
    
    func fetchMovies() -> [Movie] {
        let fetchRequest: NSFetchRequest<MovieEntity> = MovieEntity.fetchRequest()
        
        do {
            let results = try context.fetch(fetchRequest)
            return results.map { entity in
                Movie(
                    id: entity.id,
                    title: entity.title ?? "",
                    year: entity.year ?? "",
                    genre: entity.genre ?? "",
                    imdbRating: entity.imdbRating ?? "",
                    poster: entity.poster ?? ""
                )
            }
        } catch {
            print("Fetch failed: \(error)")
            return []
        }
    }
    
    func deleteAllMovies() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = MovieEntity.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            try context.save()
        } catch {
            print("Delete all failed: \(error)")
        }
    }
    
    func deleteMovie(movieID: String) {
        let fetchRequest: NSFetchRequest<MovieEntity> = MovieEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", movieID)
        
        do {
            let results = try context.fetch(fetchRequest)
            for object in results {
                context.delete(object)
            }
            saveContext() 
        } catch {
            print("Delete failed: \(error)")
        }
    }
}
