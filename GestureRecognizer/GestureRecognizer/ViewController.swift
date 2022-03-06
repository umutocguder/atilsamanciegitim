//
//  ViewController.swift
//  GestureRecognizer
//
//  Created by Nazım Umut Öçgüder on 26.08.2021.
//

import UIKit

class ViewController: UIViewController {
    var isfirst = true
    @IBOutlet weak var Label: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(changePic))
        imageView.addGestureRecognizer(gestureRecognizer)
    }
    @objc func changePic() {
        if isfirst == true  {
            isfirst = false
            imageView.image = UIImage(named:"Rootie bilgisayardaki hesap2")
            Label.text = "Rootie bilgisayardaki hesap2"
        }else {
            isfirst = true
            imageView.image = UIImage(named:"Rootie bilgisayardaki hesap")
            Label.text = "Rootie bilgisayardaki hesap"
        }
    }

}

