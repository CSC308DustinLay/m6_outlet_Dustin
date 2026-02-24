//
//  ViewController.swift
//  m6_outlet_Dustin
//
//  Created by Heather Bishop on 2/24/26.
//

import UIKit

class ViewController: UIViewController {
    
    let titles = ["First", "Second", "Third", "Fourth"]
    
    @IBOutlet var testButton: [UIButton]!
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
        for button in testButton
        {
            button.backgroundColor = .purple
            button.setTitleColor(.black, for: .normal)
            button.layer.cornerRadius = 12
            button.clipsToBounds = true
            
            if button.tag < titles.count
            {
                button.setTitle(titles[button.tag], for: .normal)
            }
        }
        
        if let buttons = buttons
        {
            buttons[0].tag = -1
            buttons[1].tag = 1
            buttons[0].setTitle("-", for: .normal)
            buttons[1].setTitle("+", for: .normal)
        }
        idkMan.text = "\(count)"
    }
    
    @IBAction func buttonTapped(_ sender: UIButton)
    {
        print("Tapped tag: \(sender.tag)")
        
        guard sender.tag < titles.count else { return }
        
        let ogTitle = titles[sender.tag]
        let currTitle = sender.title(for: .normal)!
        
        if currTitle == ogTitle
        {
            sender.setTitle("Checked", for: .normal)
            sender.backgroundColor = .green
        }
        else
        {
            sender.setTitle(ogTitle, for: .normal)
            sender.backgroundColor = .red
        }
    }
    
    @IBOutlet weak var idkMan: UILabel!
    
    @IBOutlet var buttons: [UIButton]!
    
    var count = 0
    @IBAction func actionButtons(_ sender: UIButton)
    {
        count += sender.tag
        
        idkMan.text = "\(count)"
    }
    
    
}

