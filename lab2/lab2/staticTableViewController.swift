//
//  apiTableTableViewController.swift
//  lab2
//
//  Created by Mona Zarea on 22/04/2026.
//

import UIKit

class staticTableViewController: UITableViewController {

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
                //yearLabel.text = "Release Year: \(movie.releaseYear)"
                ratingLabel.text = "Rating: \(movie.rating) ⭐"
                detailsImage.image = loadImage(named: movie.image)
                //displayImage(named: movie.poster)
               genreLabel.text =  movie.genre
                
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

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return 4
    }

    /*
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "reuseIdentifier", for: indexPath)

        // Configure the cell...

        return cell
    }
    */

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
