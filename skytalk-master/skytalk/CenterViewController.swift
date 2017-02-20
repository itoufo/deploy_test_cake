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
        let appDelegate:AppDelegate = UIApplication.shared.delegate as! AppDelegate

        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        
        let leftViewController = mainStoryboard.instantiateViewController(withIdentifier: "LeftSideView") as! LeftViewController
        //     let leftViewController = mainStoryboard.instantiateViewControllerWithIdentifier("RightSideView") as! HogeViewController
        
        let leftSideNav = UINavigationController(rootViewController: leftViewController)
        let centerNav = UINavigationController(rootViewController: self)
        //     let rightNav = UINavigationController(rootViewController: rightViewController)
        
        appDelegate.centerContainer = MMDrawerController(center: centerNav, leftDrawerViewController: leftSideNav,rightDrawerViewController:nil)
        
        //オープン方法のモード指定
        appDelegate.centerContainer!.openDrawerGestureModeMask = MMOpenDrawerGestureMode.all
        
        //クローズ方法のモード指定
        appDelegate.centerContainer!.closeDrawerGestureModeMask = MMCloseDrawerGestureMode.all

        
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
