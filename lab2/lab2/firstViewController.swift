//
//  firstViewController.swift
//  lab2
//
//  Created by Mona Zarea on 21/04/2026.
//

import UIKit

class firstViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func startAppTapped(_ sender: UIButton) {
        if let mainAppVC = storyboard?.instantiateViewController(withIdentifier: "MoviesTableVC") {
            
            mainAppVC.modalPresentationStyle = .fullScreen
            
            present(mainAppVC, animated: true, completion: nil)
        }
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
