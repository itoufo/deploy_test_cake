//
//  LeftViewController.swift
//  skytalk
//
//  Created by walker on 2017/02/20.
//  Copyright © 2017年 ryuki kudo. All rights reserved.
//

import UIKit
import MMDrawerController

class LeftViewController: UIViewController {
    /// 画面1へ遷移するためのボタン
    @IBOutlet weak var btnToView1: UIButton!
    /// 画面2へ遷移するためのボタン
    @IBOutlet weak var btnToView2: UIButton!

    /**
     画面1 / 画面2への遷移が実行する関数
     MMDrawerControllerのcenterViewControllerからMainViewControllerを取得し、
     performSegueWithIdentifierでMainViewControllerのIdを利用して画面遷移する。
     MainViewのControllerのSegueを使うことで、サイドバーの画面内で切り替わらず、MainViewの画面が切り替わるようになる。
     
     - parameter segueId: StoryBardのMainViewControllerのSegueの各ID
     */
    func toView(segueId: String) {
        // CenterViewを取得し、CenterViewのSegueを使って画面遷移
        let mainView = (self.mm_drawerController.centerViewController as! UINavigationController).childViewControllers[0] as! ViewController
        mainView.performSegue(withIdentifier: segueId,sender: nil)
        
        // サイドメニューを閉じる
        let appDelegate:AppDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.centerContainer!.toggle(MMDrawerSide.left,animated: true, completion:nil)
    }
    

    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }

}
