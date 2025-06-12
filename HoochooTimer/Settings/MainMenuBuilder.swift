//
//  MainMenuBuilder.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Cocoa

class MainMenuBuilder {
    private var settingsWindow: SettingsWindowController?
    
    func createDefaultMainMenu() -> NSMenu {
        let mainMenu = NSMenu()
        
        // MARK: - App Menu
        let appMenuItem = NSMenuItem()
        let appMenu = NSMenu()
        
        let appName = ProcessInfo.processInfo.processName
        appMenu.addItem(withTitle: "About \(appName)", action: #selector(NSApplication.orderFrontStandardAboutPanel(_:)), keyEquivalent: "")
        appMenu.addItem(NSMenuItem.separator())
        let settingsItem = NSMenuItem(title: "Settings…", action: #selector(openSettings), keyEquivalent: ",")
        settingsItem.target = self
        appMenu.addItem(settingsItem)
        appMenu.addItem(NSMenuItem.separator())
        appMenu.addItem(withTitle: "Hide \(appName)", action: nil, keyEquivalent: "H")
        appMenu.addItem(withTitle: "Hide Others", action: nil, keyEquivalent: "")
        appMenu.addItem(withTitle: "Show All", action: nil, keyEquivalent: "")
        appMenu.addItem(NSMenuItem.separator())
        appMenu.addItem(withTitle: "Quit \(appName)", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        
        appMenuItem.submenu = appMenu
        mainMenu.addItem(appMenuItem)
        
        // MARK: - View Menu
        let viewMenuItem = NSMenuItem()
        let viewMenu = NSMenu(title: "View")
        
        viewMenu.addItem(withTitle: "viewmenu", action: nil, keyEquivalent: "")
        
        viewMenuItem.submenu = viewMenu
        mainMenu.addItem(viewMenuItem)
        
        // MARK: - Window Menu
        
        let windowMenuItem = NSMenuItem()
        let windowMenu = NSMenu(title: "Window")
        
        windowMenu.addItem(withTitle: "window", action: nil, keyEquivalent: "")
        
        windowMenuItem.submenu = windowMenu
        mainMenu.addItem(windowMenuItem)
        
        // MARK: - Help Menu
        
        let helpMenuItem = NSMenuItem()
        let helpMenu = NSMenu(title: "Help")
        
        helpMenu.addItem(withTitle: "Send \(appName) Feedback to Apple", action: nil, keyEquivalent: "")
        helpMenu.addItem(withTitle: "\(appName) Help", action: nil, keyEquivalent: "")
        
        helpMenuItem.submenu = helpMenu
        mainMenu.addItem(helpMenuItem)
        
        return mainMenu
    }
    // MARK: - Action
    @objc
    func openSettings() {
        if settingsWindow == nil {
            settingsWindow = SettingsWindowController()
        }
        settingsWindow?.showWindow(nil)
        settingsWindow?.window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
