//
//  SceneDelegate.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/17.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate, UITabBarControllerDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        self.window = UIWindow(windowScene: windowScene)
        self.window?.frame = UIScreen.main.bounds
        self.window?.backgroundColor = UIColor.white
        
        let tabController = UITabBarController()
        
        let homeVC = HomeViewController()
        homeVC.tabBarItem.title = "首页"
//        homeVC.tabBarItem.image = UIImage(named: "home")
//        homeVC.tabBarItem.selectedImage =
        
        let secondVC = SecondViewController()
        secondVC.tabBarItem.title = "第二页"
//        secondVC.tabBarItem.image = UIImage(named: "second")
        
        let meVC = MeViewController()
        meVC.tabBarItem.title = "我"
//        meVC.tabBarItem.image = UIImage(named: "me")
        
        let VCArray = [homeVC, secondVC, meVC];
        tabController.viewControllers = VCArray
        
        let nav = UINavigationController(rootViewController: tabController)
        // 设置选中的 vc
//        tabController.selectedIndex = 0
        
        self.window?.rootViewController = nav
        self.window?.makeKeyAndVisible()
        
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }
    
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        print(String(describing: type(of: viewController)))
    }


}

