//
//  ViewController.swift
//  tableView
//
//  Created by Абай Сулейменов on 15.03.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var surnameLabel: UILabel!
    
    var song = Songs()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        nameLabel.text = song.name
        surnameLabel.text = song.artist
        imageView.image = UIImage(named: song.image)
    }


}

