//
//  TableViewController.swift
//  lab2
//
//  Created by Mona Zarea on 18/04/2026.
//

import UIKit

enum DataMode {
    case sqlite
    case api
}

class TableViewController: UITableViewController {
    var movies: [Movie] = []
    var currentMode: DataMode = .sqlite
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Movies List"
        
        activityIndicator.center = self.view.center
        activityIndicator.hidesWhenStopped = true
        self.view.addSubview(activityIndicator)
        
        let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addMovieTapped))
        self.navigationItem.rightBarButtonItem = addButton
        
        
    }
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
        if currentMode == .sqlite {
                self.movies = MovieDBManager.shared.fetchMovies()
                self.tableView.reloadData()
            } else {
                fetchMoviesFromAPI()
            }
    }
    
    @objc func addMovieTapped() {
        if let addVC = storyboard?.instantiateViewController(withIdentifier: "AddMovieVC") as? addViewController {
            addVC.delegate = self
            self.navigationController?.pushViewController(addVC, animated: true)
        }
        
        
    }
    // MARK: - Table view data source
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return movies.count
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCell", for: indexPath) as! MovieTableViewCell
        let movie = movies[indexPath.row]
        
        cell.title.text = movie.title
        cell.rating.text = "Rating: \(movie.rating)"
        //cell.movieImage.image = loadImage(named: movie.image)
        cell.movieImage.image = UIImage(named: "placeholder")
            
            if movie.image.hasPrefix("http") {
                if let url = URL(string: movie.image) {
                    URLSession.shared.dataTask(with: url) { data, response, error in
                        if let data = data, let downloadedImage = UIImage(data: data) {
                            DispatchQueue.main.async {
                                if let updateCell = tableView.cellForRow(at: indexPath) as? MovieTableViewCell {
                                    updateCell.movieImage.image = downloadedImage
                                }
                            }
                        }
                    }.resume()
                }
            } else {
                cell.movieImage.image = loadImage(named: movie.image)
            }
        cell.releaseYear.text = "Year: \(movie.releaseYear)"
        
        // to be circle
        cell.movieImage.layer.cornerRadius = cell.movieImage.frame.height / 2
        cell.movieImage.clipsToBounds = true
        
        // to add borders
        cell.movieImage.layer.borderWidth = 1
        cell.movieImage.layer.borderColor = UIColor.lightGray.cgColor
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedMovie = movies[indexPath.row]
        
        if let detailsVC = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as? staticTableViewController {
            
            detailsVC.movie = selectedMovie
            
            self.navigationController?.pushViewController(detailsVC, animated: true)
        }
    }
    
    func loadImage(named: String) -> UIImage? {
        if let assetImage = UIImage(named: named) { return assetImage }
        
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let fileURL = path.appendingPathComponent(named)
        if let offlineImage = UIImage(contentsOfFile: fileURL.path) { return offlineImage }
        
        if let url = URL(string: named), let data = try? Data(contentsOf: url) {
            return UIImage(data: data)
        }

        return UIImage(named: "placeholder") 
    }
    
    func fetchMoviesFromAPI() {
//        let urlString = "https://fooapi.com/api/movies"
//        guard let url = URL(string: urlString) else { return }
//        
//        activityIndicator.startAnimating()
//        
//        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
//            guard let self = self else { return }
//            
//            if let error = error {
//                print("Network Error: \(error.localizedDescription)")
//                self.loadOfflineCoreData()
//                return
//            }
//            
//            guard let data = data else { return }
//            
//            do {
//                let result = try JSONDecoder().decode(MovieResponse.self, from: data)
//                
//        
//                CoreDataManager.shared.deleteAllMovies()
//                
//                for movie in result.data {
//                    CoreDataManager.shared.saveMovie(from: movie)
//                }
//
//                DispatchQueue.main.async {
//                    self.activityIndicator.stopAnimating()
//                    self.movies = result.data
//                    self.tableView.reloadData()
//                }
//            } catch {
//                print("Decoding Error: \(error)")
//                self.loadOfflineCoreData()
//            }
//        }.resume()
        self.loadOfflineCoreData()

    }

    func loadOfflineCoreData() {
        let offlineMovies = CoreDataManager.shared.fetchMovies()
        DispatchQueue.main.async {
            self.activityIndicator.stopAnimating()
            self.movies = offlineMovies
            self.tableView.reloadData()
            
            if offlineMovies.isEmpty {
                print("No internet and no offline cache available.")
            }
        }
    }
    
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            let movieToDelete = movies[indexPath.row]
            if currentMode == .api {
                if let id = movieToDelete.id {
                    CoreDataManager.shared.deleteMovie(movieID: id)
                }
            } else {
                // MovieDBManager.shared.deleteMovie(movieToDelete)
            }
            
            movies.remove(at: indexPath.row)
            
            tableView.deleteRows(at: [indexPath], with: .fade)
            
            print("Movie deleted: \(movieToDelete.title)")
        }
    }
    /*
     // Override to support conditional editing of the table view.
     override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
     // Return false if you do not want the specified item to be editable.
     return true
     }
     */
    
    /*
     // Override to support editing the table view.
     override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
     if editingStyle == .delete {
     // Delete the row from the data source
     tableView.deleteRows(at: [indexPath], with: .fade)
     } else if editingStyle == .insert {
     // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
     }
     }
     */
    
    /*
     // Override to support rearranging the table view.
     override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {
     
     }
     */
    
    /*
     // Override to support conditional rearranging of the table view.
     override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
     // Return false if you do not want the item to be re-orderable.
     return true
     }
     */
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
    }
extension TableViewController: AddMovieDelegate {
    func didAddMovie(_ movie: Movie) {
        MovieDBManager.shared.addMovie(movie: movie)
        CoreDataManager.shared.saveMovie(from: movie)
        self.tableView.reloadData()
//        self.movies.append(movie)
//        self.tableView.reloadData()
//        print("Movie Added to List: \(movie.title)")
    }
}
