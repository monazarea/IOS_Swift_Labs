//
//  addViewController.swift
//  lab2
//
//  Created by Mona Zarea on 19/04/2026.
//

import UIKit
import Photos
class addViewController: UIViewController ,UIImagePickerControllerDelegate,UINavigationControllerDelegate{

    
    @IBOutlet weak var genreInput: UITextField!
    @IBOutlet weak var releaseYearInput: UITextField!
    @IBOutlet weak var ratingInput: UITextField!
    @IBOutlet weak var titleInput: UITextField!
    
    var selectedImageName: String?
    
    weak var delegate: AddMovieDelegate?
    
    var imgPicker : UIImagePickerController!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imgPicker = UIImagePickerController()
        imgPicker.delegate = self
        

    }
    @IBAction func doneBtn(_ sender: Any) {
        guard let title = titleInput.text, !title.isEmpty,
              let image = selectedImageName else {
            print("Missing Title or Image!")
            return
        }
        
        let ratingStr = ratingInput.text ?? "0.0"
        let yearStr = releaseYearInput.text ?? "2026"
        
        let genresArray = genreInput.text?.components(separatedBy: ",") ?? []
        let genresString = genresArray.joined(separator: ", ")

        let newMovie = Movie(
            id: nil,
            title: title,
            year: yearStr,
            genre: genresString,
            imdbRating: ratingStr,
            poster: image
        )

        delegate?.didAddMovie(newMovie)

        self.navigationController?.popViewController(animated: true)
    }

    @IBAction func imageTapped(_ sender: UIButton) {
        if let imageName = sender.restorationIdentifier {
                    selectedImageName = imageName
                    print("Selected image: \(imageName)")
                    
                    sender.alpha = 0.5
                }
        
    }
    
    @IBAction func galleryTapped(_ sender: UIButton) {
        PHPhotoLibrary.requestAuthorization{ _ in}
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary){
            imgPicker.sourceType = .photoLibrary
            imgPicker.allowsEditing = true
            present(imgPicker,animated: true, completion: nil)
            
        }
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let selectedUIImage = info[.originalImage] as? UIImage {
            
            if let fileName = saveImageToDisk(image: selectedUIImage) {
                self.selectedImageName = fileName
                print("Image saved as: \(fileName)")
            }
        }
        
        picker.dismiss(animated: true, completion: nil)
    }
//    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//        selectedImageName = info[.originalImage] as!
//    }
    
    
    func saveImageToDisk(image: UIImage) -> String? {
        let fileName = "movie_\(UUID().uuidString).png"
        
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        
        let fileURL = documentsDirectory.appendingPathComponent(fileName)
        
        if let data = image.pngData() {
            do {
                try data.write(to: fileURL)
                return fileName
            } catch {
                print("Error saving image: \(error)")
                return nil
            }
        }
        return nil
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
