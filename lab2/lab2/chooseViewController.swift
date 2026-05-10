//
//  chooseViewController.swift
//  lab2
//
//  Created by Mona Zarea on 22/04/2026.
//

import UIKit

class chooseViewController: UIViewController {

    @IBAction func getApiData(_ sender: UIButton) {
        navigateToMoviesList(mode: .api)
    }
    
    @IBAction func getofflineData(_ sender: Any) {
        navigateToMoviesList(mode: .sqlite)
    }
    
    func navigateToMoviesList(mode: DataMode) {
        if let tableVC = storyboard?.instantiateViewController(withIdentifier: "MoviesTableVC") as? TableViewController {
            tableVC.currentMode = mode
            self.navigationController?.pushViewController(tableVC, animated: true)
        }
    }
}
