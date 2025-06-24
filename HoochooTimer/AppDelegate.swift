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
    
    var isCatEnabled: Bool = SettingsData.isCatEnabled {
        didSet {
            SettingsData.isCatEnabled = isCatEnabled
            handleCatWindow()
        }
    }
    
    var isTimerEnabled: Bool = SettingsData.isTimerEnabled {
        didSet {
            SettingsData.isTimerEnabled = isTimerEnabled
            handleTimerWindow()
        }
    }

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        SettingsData.registerDefaults()
        mainMenuBuilder = MainMenuBuilder()
        NSApp.mainMenu = mainMenuBuilder.createDefaultMainMenu()
        statusBarController = StatusBarController()
        setupObservers()
        showTimerWindow()
        showCatWindow()
    }
    
    func setupObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(handleAppSettings(_:)), name: .updateAppSetting, object: nil)
    }
    
    func showTimerWindow() {
        guard isTimerEnabled == true else { return }
        timerWindowController = TimerWindowController()
        timerWindowController.showWindow(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    
    func showCatWindow() {
        guard isCatEnabled == true else { return }
        catWindowController = CatWindowController()
        catWindowController.showCat()
    }
    
    private func handleCatWindow() {
        if isCatEnabled {
            if catWindowController == nil {
                showCatWindow()
            }
        } else {
            if catWindowController != nil {
                catWindowController.close()
                catWindowController = nil
            }
        }
    }
    
    private func handleTimerWindow() {
        if isTimerEnabled {
            if timerWindowController == nil {
                showTimerWindow()
            }
        } else {
            timerWindowController.close()
            timerWindowController = nil
        }
    }
    
    @objc
    private func handleAppSettings(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let enableCat = userInfo["isCatEnabled"] as? Bool,
              let enableTimer = userInfo["isTimerEnabled"] as? Bool
        else { return }
        isCatEnabled = enableCat
        isTimerEnabled = enableTimer
    }

    func applicationWillTerminate(_ aNotification: Notification) {
        // Insert code here to tear down your application
    }

    func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
        return true
    }
}

