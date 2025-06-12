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
    private var controlView: StatusView
    
    init() {
        controlView = StatusView(frame: NSRect(x: 0, y: 0, width: 300, height: 35))
        
        controlView.onDoubleClick = {
            NSApp.sendAction(#selector(NSMenu.cancelTracking), to: nil, from: nil)
            if let appDelegate = NSApp.delegate as? AppDelegate,
               let window = appDelegate.timerWindowController?.window {
                window.makeKeyAndOrderFront(nil)
                NSApp.activate(ignoringOtherApps: true)
            }
        }
        
//        let controlViewGlass = NSGlassEffectView()
        
        statusBar = NSStatusBar()
        statusBarItem = statusBar.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusBarItem.button {
            button.image = NSImage(systemSymbolName: "cat.fill", accessibilityDescription: nil)
            let statusMenuItem = NSMenuItem()
            statusMenuItem.view = controlView
            statusMenuItem.target = self
            
            let statusMenu = NSMenu()
            statusMenu.addItem(statusMenuItem)
            
            statusMenu.addItem(NSMenuItem.separator())
            statusMenu.addItem(withTitle: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "")
            
            statusBarItem.menu = statusMenu
        }
    }
}
