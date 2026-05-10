//
//  ViewController.swift
//  ThreadingLab
//
//  Created by Mona Zarea on 28/04/2026.
//

import UIKit

class ViewController: UIViewController {

    @IBAction func showImage(_ sender: Any) {
        fetchData()
        
    }
    @IBOutlet weak var myImage: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        testAsyncExample()
        //testOperationDependency()
        // Do any additional setup after loading the view.
    }
    
    func fetchData(){
        guard let url = URL(string: "https://cdn.shopify.com/s/files/1/0344/6469/files/melted12_4e189508-0c43-406c-a76a-d6f05053163f.jpg?v=1574822154")else{ return }
        DispatchQueue.global(qos: .userInitiated).async {
            
            do{
                let data = try Data(contentsOf: url)
                if let image = UIImage(data : data){
                    DispatchQueue.main.async{[weak self] in
                        self?.myImage.image = image
                    }
                }
            }catch{
                print(error.localizedDescription)
                
            }
               
            }
            
    }
    
    func testAsyncExample() {
        
        DispatchQueue.global().async{
            for _ in 1...10{
                print("Async1111")
            }
        }
        
        DispatchQueue.global().sync{
            for _ in 1...10{
                print("Async2222")
            }
            
        }
        
    }
    
    func testOperationDependency() {
        let queue = OperationQueue()
        
        let downloadOperation = BlockOperation {
            print("downloading...")
            Thread.sleep(forTimeInterval: 2)
        }
        
        let filterOperation = BlockOperation {
            print("adding filter ")
        }
        
        let savingOperation = BlockOperation {
            print("saved successfully")
        }
        
        filterOperation.addDependency(downloadOperation)
        savingOperation.addDependency(filterOperation)
        
        queue.addOperations([savingOperation, filterOperation, downloadOperation], waitUntilFinished: false)
        
        print("operation started in background ")
    }

}

