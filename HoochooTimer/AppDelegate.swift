//
//  AppDelegate.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

//@main
class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBarController: StatusBarController!
    var catWindowController: CatWindowController!
    var timerWindowController: TimerWindowController!
    var mainMenuBuilder: MainMenuBuilder!

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        SettingsData.registerDefaults()
        mainMenuBuilder = MainMenuBuilder()
        NSApp.mainMenu = mainMenuBuilder.createDefaultMainMenu()
        statusBarController = StatusBarController()
        showTimerWindow()
        // NEW: Show Cat window at launch
//        catWindowController = CatWindowController()
//        catWindowController.showCat()
    }
    
    func showTimerWindow() {
        timerWindowController = TimerWindowController()
        timerWindowController.showWindow(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    func applicationWillTerminate(_ aNotification: Notification) {
        // Insert code here to tear down your application
    }

    func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
        return true
    }
}

