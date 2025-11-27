//
//  SceneDelegate.swift
//  LiquidGlassUIKit
//
//  Created by Mahi on 27/11/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        // Configure global system appearances
        configureSystemAppearances()

        // Create window and root view controller
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = makeRootController()
        window.tintColor = .systemBlue
        self.window = window
        window.makeKeyAndVisible()
    }

    // MARK: - Root Tab Controller
    private func makeRootController() -> UIViewController {
        // Home
        let homeVC = HomeViewController()
        homeVC.title = "Home"
        let homeNav = UINavigationController(rootViewController: homeVC)
        homeNav.tabBarItem = UITabBarItem(title: "Home",
                                          image: UIImage(systemName: "house"),
                                          selectedImage: UIImage(systemName: "house.fill"))

        // Search
        let searchVC = SearchViewController()
        searchVC.title = "Search"
        let searchNav = UINavigationController(rootViewController: searchVC)
        searchNav.tabBarItem = UITabBarItem(title: "Search",
                                            image: UIImage(systemName: "magnifyingglass"),
                                            selectedImage: UIImage(systemName: "magnifyingglass"))

        let tab = UITabBarController()
        tab.viewControllers = [homeNav, searchNav]
        return tab
    }

    // MARK: - System Appearances
    private func configureSystemAppearances() {
        // UINavigationBar
        let navAppearance = UINavigationBarAppearance()
        if #available(iOS 26.0, *) {
            navAppearance.configureWithTransparentBackground()
            navAppearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        } else {
            navAppearance.configureWithDefaultBackground()
        }
        navAppearance.shadowColor = nil
        UINavigationBar.appearance().standardAppearance = navAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
        UINavigationBar.appearance().compactAppearance = navAppearance
        UINavigationBar.appearance().compactScrollEdgeAppearance = navAppearance

        // UITabBar
        let tabAppearance = UITabBarAppearance()
        if #available(iOS 26.0, *) {
            tabAppearance.configureWithTransparentBackground()
            tabAppearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        } else {
            tabAppearance.configureWithDefaultBackground()
        }
        UITabBar.appearance().standardAppearance = tabAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabAppearance

        // UIToolbar
        let toolbarAppearance = UIToolbarAppearance()
        if #available(iOS 26.0, *) {
            toolbarAppearance.configureWithTransparentBackground()
            toolbarAppearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        } else {
            toolbarAppearance.configureWithDefaultBackground()
        }
        UIToolbar.appearance().standardAppearance = toolbarAppearance
        UIToolbar.appearance().compactAppearance = toolbarAppearance
        if #available(iOS 15.0, *) {
            UIToolbar.appearance().scrollEdgeAppearance = toolbarAppearance
        }

        // Handle Reduce Transparency
        if UIAccessibility.isReduceTransparencyEnabled {
            navAppearance.backgroundEffect = nil
            navAppearance.backgroundColor = UIColor.systemBackground
            UINavigationBar.appearance().standardAppearance = navAppearance
            UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
            UINavigationBar.appearance().compactAppearance = navAppearance
            UINavigationBar.appearance().compactScrollEdgeAppearance = navAppearance

            tabAppearance.backgroundEffect = nil
            tabAppearance.backgroundColor = UIColor.systemBackground
            UITabBar.appearance().standardAppearance = tabAppearance
            UITabBar.appearance().scrollEdgeAppearance = tabAppearance

            toolbarAppearance.backgroundEffect = nil
            toolbarAppearance.backgroundColor = UIColor.systemBackground
            UIToolbar.appearance().standardAppearance = toolbarAppearance
            UIToolbar.appearance().compactAppearance = toolbarAppearance
            if #available(iOS 15.0, *) {
                UIToolbar.appearance().scrollEdgeAppearance = toolbarAppearance
            }
        }
    }

    // MARK: - UIScene Lifecycle
    func sceneDidDisconnect(_ scene: UIScene) { }
    func sceneDidBecomeActive(_ scene: UIScene) { }
    func sceneWillResignActive(_ scene: UIScene) { }
    func sceneWillEnterForeground(_ scene: UIScene) { }
    func sceneDidEnterBackground(_ scene: UIScene) {
        (UIApplication.shared.delegate as? AppDelegate)?.saveContext()
    }
}
