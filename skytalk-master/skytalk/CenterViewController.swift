//
//  CenterViewController.swift
//  skytalk
//
//  Created by walker on 2017/02/20.
//  Copyright © 2017年 ryuki kudo. All rights reserved.
//

import UIKit
import MMDrawerController

class CenterViewController: UIViewController {
        
    @IBOutlet weak var openLeft: UIButton!
    override func viewDidLoad() {
        func openLeftMenuAction(_ sender: Any) {
            let appDelegate:AppDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.centerContainer!.toggle(MMDrawerSide.left, animated: true, completion:nil)
        }
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func hamburgerButtonTapped(sender: AnyObject) {NSLog("clicked")

        let appDelegate:AppDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.centerContainer!.toggle(MMDrawerSide.left, animated: true, completion:nil)
    }

}
