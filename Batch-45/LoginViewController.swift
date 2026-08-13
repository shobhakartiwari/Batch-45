//
//  LoginViewController.swift
//  Batch-45
//
//  Created by Shobhakar Tiwari on 8/13/26.
//

import UIKit

class LoginViewController: UIViewController {

    // MARK: - Property
    
    var receivedText: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("Received text: \(receivedText ?? "")")
    }
    
    // MARK: Helper function
    
    @IBAction func navigateToPreviousScreen(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
}
