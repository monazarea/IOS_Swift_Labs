//
//  ViewController.swift
//  lab2
//
//  Created by Mona Zarea on 15/04/2026.
//

import UIKit


class ViewController: UIViewController {

    @IBOutlet weak var inputSalary: UITextField!
    @IBOutlet weak var outputSalary: UILabel!
    
    @IBAction func ManagerBtn(_ sender: Any) {
        let base = Double(inputSalary.text ?? "") ?? 0.0
        let mang = Manager(baseSalary: base)
        let totalSalary = mang.getSalary()
        outputSalary.text = "Manager Total: \(totalSalary)"

    }
    
    @IBAction func employeeBtn(_ sender: Any) {
        
        let base = Double(inputSalary.text ?? "") ?? 0.0
                
        let emp = Employee(baseSalary: base)
        let totalSalary = emp.getSalary()
                
        outputSalary.text = "Employee Total: \(totalSalary)"
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        inputSalary.placeholder = "Enter base salary"
        // Do any additional setup after loading the view.
    }

    @IBAction func goNext(_ sender: Any) {
        
        if let movieVC = self.storyboard?.instantiateViewController(withIdentifier: "MovieTableVC"){
            self.navigationController?.pushViewController(movieVC, animated: true)

        }
    }
    
}

