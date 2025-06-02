//
//  MenuBarController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Cocoa

class StatusBarController {
    private var statusBar: NSStatusBar!
    private var statusBarItem: NSStatusItem!
    private var controlView: MiniMenuView
    
    init() {
        controlView = MiniMenuView(frame: NSRect(x: 0, y: 0, width: 300, height: 35))
        
        statusBar = NSStatusBar()
        statusBarItem = statusBar.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusBarItem.button {
            button.image = NSImage(systemSymbolName: "cat.fill", accessibilityDescription: nil)
            let groupMenuItem = NSMenuItem()
            groupMenuItem.view = controlView
            groupMenuItem.target = self
            
            let mainMenu = NSMenu()
            mainMenu.addItem(groupMenuItem)
            statusBarItem.menu = mainMenu
            
        }
    }
}
