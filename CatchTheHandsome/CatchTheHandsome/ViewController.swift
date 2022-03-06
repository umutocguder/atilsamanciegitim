//
//  ViewController.swift
//  CatchTheHandsome
//
//  Created by Nazım Umut Öçgüder on 26.08.2021.
//

import UIKit

class ViewController: UIViewController {

    var score = 0
    var counter = 0
    var timer = Timer()
    var htimer = Timer()
    var hs = 0
    var handsomeArr = [UIImageView] ()
     @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var HighScoreLabel: UILabel!
    
    @IBOutlet weak var Handsome1: UIImageView!
    @IBOutlet weak var Handsome2: UIImageView!
    @IBOutlet weak var Handsome3: UIImageView!
    @IBOutlet weak var Handsome4: UIImageView!
    
    @IBOutlet weak var Handsome5: UIImageView!
    
    @IBOutlet weak var Handsome6: UIImageView!
    
    
    @IBOutlet weak var Handsome7: UIImageView!
    
    @IBOutlet weak var Handsome8: UIImageView!
    
    
    @IBOutlet weak var Handsome9: UIImageView!
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        HighScoreLabel.text = "High Score \(hs)"
        
        let hsdefault = UserDefaults.standard.object(forKey: "hs")
        if let newScore = hsdefault as? Int {
            hs = newScore
            HighScoreLabel.text = "High Score \(hs)"
        }
        
        
        scoreLabel.text = "Score: \(score)"
        Handsome1.isUserInteractionEnabled = true
                Handsome2.isUserInteractionEnabled = true
                Handsome3.isUserInteractionEnabled = true
                Handsome4.isUserInteractionEnabled = true
                Handsome5.isUserInteractionEnabled = true
                Handsome6.isUserInteractionEnabled = true
                Handsome7.isUserInteractionEnabled = true
                Handsome8.isUserInteractionEnabled = true
                Handsome9.isUserInteractionEnabled = true
                
                let recognizer1 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer2 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer3 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer4 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer5 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer6 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer7 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer8 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                let recognizer9 = UITapGestureRecognizer(target: self, action: #selector(increaseScore))
                
                Handsome1.addGestureRecognizer(recognizer1)
                Handsome2.addGestureRecognizer(recognizer2)
                Handsome3.addGestureRecognizer(recognizer3)
                Handsome4.addGestureRecognizer(recognizer4)
                Handsome5.addGestureRecognizer(recognizer5)
                Handsome6.addGestureRecognizer(recognizer6)
                Handsome7.addGestureRecognizer(recognizer7)
                Handsome8.addGestureRecognizer(recognizer8)
                Handsome9.addGestureRecognizer(recognizer9)
        
                handsomeArr=[
                    Handsome1,
                    Handsome2,
                    Handsome3,
                    Handsome4,
                    Handsome5,
                    Handsome6,
                    Handsome7,
                    Handsome8,
                    Handsome9
                    
                ]
                hide()
                counter = 10
        timeLabel.text = "\(counter)"
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(f), userInfo: nil, repeats: true)
        htimer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(hide), userInfo: nil, repeats: true)
    }
    @objc func hide()  {
        
        for handsome in handsomeArr {
            handsome.isHidden = true
        }
        let rand = Int(arc4random_uniform(UInt32(handsomeArr.count - 1)))
        handsomeArr[rand].isHidden = false
    }
    
    @objc func f(){
        
        timeLabel.text = "\(counter)"
              counter -= 1
              if counter < 0 {
                  timer.invalidate()
                htimer.invalidate()
                for handsome in handsomeArr {
                           handsome.isHidden = true
                       }
                //alert attım
                let alert = UIAlertController(title: "no time left", message: "Again ?", preferredStyle: UIAlertController.Style.alert)
                let ok = UIAlertAction(title: "ok", style: UIAlertAction.Style.cancel, handler: nil)
                let rep = UIAlertAction(title: "replay", style: UIAlertAction.Style.default) { UIAlertAction in
                    //rep func
                    if self.score > self.hs {
                        self.hs = self.score
                        self.HighScoreLabel.text = "High Score \(self.hs)"
                        UserDefaults.standard.set(self.hs, forKey: "hs")
                    }
                    self.score = 0
                    self.scoreLabel.text = "Score: \(self.score)"
                    self.counter = 10
                    self.timeLabel.text =   "\(self.counter)"
                    self.timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(self.f), userInfo: nil, repeats: true)
                    self.htimer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(self.hide), userInfo: nil, repeats: true)
                }
                alert.addAction(ok)
                alert.addAction(rep)
                self.present(alert, animated: true, completion: nil)
              }
              
        
    }
    
    @objc func increaseScore() {
        score += 1
        scoreLabel.text = "Score: \(score)"
    }
}

