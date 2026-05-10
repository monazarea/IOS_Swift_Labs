//
//  DetailsViewController.swift
//  lab2
//
//  Created by Mona Zarea on 18/04/2026.
//

import UIKit

class DetailsViewController: UIViewController {

    @IBOutlet weak var detailsImage: UIImageView!
        @IBOutlet weak var titleLabel: UILabel!
        @IBOutlet weak var yearLabel: UILabel!
        @IBOutlet weak var ratingLabel: UILabel!
        @IBOutlet weak var genreLabel: UITextView!
        
        var movie: Movie?

        override func viewDidLoad() {
            super.viewDidLoad()
            
            if let movie = movie {
                titleLabel.text = movie.title
                yearLabel.text = "Release Year: \(movie.releaseYear)"
                ratingLabel.text = "Rating: \(movie.rating) ⭐"
                detailsImage.image = loadImage(named: movie.image)
                //displayImage(named: movie.poster)
               //genreLabel.text = "Genre: " + movie.genre.joined(separator: ", ")
                
                self.title = movie.title
            }
        }
    
    
    func loadImage(named: String) -> UIImage? {
        if let assetImage = UIImage(named: named) { return assetImage }
        
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let fileURL = path.appendingPathComponent(named)
        if let offlineImage = UIImage(contentsOfFile: fileURL.path) { return offlineImage }
        
        if let url = URL(string: named) {
                    URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
                        if let data = data, let downloadedImage = UIImage(data: data) {
                            DispatchQueue.main.async {
                                self?.detailsImage.image = downloadedImage
                            }
                        }
                    }.resume()
                }
        return UIImage(named: "placeholder")
    }
}
