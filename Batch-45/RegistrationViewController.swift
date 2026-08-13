//
//  ViewController.swift
//  Batch-45
//
//  Created by Shobhakar Tiwari on 8/10/26.
//

import UIKit

class RegistrationViewController: UIViewController {

    // MARK: - Properties
    
    /// full name text field
    @IBOutlet weak var fullNameTextField: UITextField!
    
    /// create account button
    @IBOutlet weak var createAccountButton: UIButton!
    
    // MARK: - View Life Cycle Method(s)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("view did load")
    }
    
    // MARK: User Defined Methods
    
    func navigateToLogin() {
        let objLoginVC = self.storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController
        
        if let objLoginVC = objLoginVC {
            objLoginVC.receivedText = fullNameTextField.text ?? "no text is being passed"
            self.navigationController?.pushViewController(objLoginVC, animated: true)
        }
    }
    
    
    @IBAction func createButtonAction(_ sender: Any) {
        print("create account button tapped")
        
        if validateUserName() {
            print("valid user name")
            navigateToLogin()
        }
        else {
            print("please enter valid user name")
        }
    }
    
    func validateUserName() -> Bool {
        guard let name = fullNameTextField.text, !name.isEmpty else {
            return false
        }
        
        return true
    }
}

