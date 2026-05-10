//
//  myPageViewController.swift
//  lab2
//
//  Created by Mona Zarea on 21/04/2026.
//

import UIKit

class myPageViewController: UIPageViewController ,UIPageViewControllerDelegate, UIPageViewControllerDataSource{
    
    var arrContainer = [UIViewController]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let vc1 = storyboard?.instantiateViewController(withIdentifier: "firstVC")
        let vc2 = storyboard?.instantiateViewController(withIdentifier: "secondVC")

        arrContainer.append(vc1!)
        arrContainer.append(vc2!)
         
        delegate = self
        dataSource = self
        
        if let vc1 = arrContainer.first{
            setViewControllers([vc1], direction: .forward, animated: true, completion: nil)
        }
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let currentIndex = arrContainer.firstIndex(of: viewController) else{return nil}
        let previousIndex = currentIndex - 1
        guard previousIndex>=0 else{return nil}
        return arrContainer[previousIndex]
        
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let currentIndex = arrContainer.firstIndex(of: viewController) else{return nil}
        let nextIndex = currentIndex + 1
        guard nextIndex<arrContainer.count else{return nil}
        return arrContainer[nextIndex]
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
