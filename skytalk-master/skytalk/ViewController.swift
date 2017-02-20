//
//  ViewController.swift
//  skytalk
//
//  Created by ryuki kudo on 2017/02/11.
//  Copyright © 2017年 ryuki kudo. All rights reserved.
//

import UIKit
import MMDrawerController

class ViewController: UIViewController {
//    var myAp = UIApplication.shared.delegate as!AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func hamburgerButtonTapped(sender: AnyObject) {
        let appDelegate:AppDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.centerContainer!.toggle(MMDrawerSide.left,animated: true, completion:nil)
    }

}

