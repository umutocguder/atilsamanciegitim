//
//  ViewController.swift
//  AlertProject
//
//  Created by Nazım Umut Öçgüder on 26.08.2021.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var username: UITextField!
    @IBOutlet weak var Pw: UITextField!
    @IBOutlet weak var Pw2: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func Buttonclicked(_ sender: Any) {
        if username.text == "" {
                  makeAlert(titleInput: "Error", messageInput: "Username not found!")
              } else if Pw.text == "" {
                  makeAlert(titleInput: "Error", messageInput: "Password not found!")
              } else if Pw.text != Pw2.text {
                  makeAlert(titleInput: "Error", messageInput: "Passwords do no match")
              } else {
                 makeAlert(titleInput: "Success", messageInput: "User OK")
              }
    }
    
     func makeAlert(titleInput: String, messageInput:String) {
         let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
         let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
         alert.addAction(okButton)
         self.present(alert, animated: true, completion: nil)
     }
    
}

